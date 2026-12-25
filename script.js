(function () {
    "use strict";

    var KEYWORDS = ["and", "break", "do", "else", "elseif", "end", "false", "for", "function", "goto", "if", "in", "local", "nil", "not", "or", "repeat", "return", "then", "true", "until", "while"];
    var BUILTINS = ["game", "workspace", "script", "Instance", "Enum", "UDim2", "UDim", "Color3", "Vector2", "Vector3", "TweenInfo", "task", "string", "table", "math", "os", "pcall", "xpcall", "loadstring", "require", "getgenv", "request", "writefile", "readfile", "isfile", "delfile", "listfiles", "makefolder", "isfolder", "print", "warn", "error", "assert", "type", "tostring", "tonumber", "pairs", "ipairs", "next", "unpack", "self"];

    function escapeHtml(value) {
        return String(value).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/\"/g, "&quot;").replace(/'/g, "&#39;");
    }

    function highlightLua(source) {
        var out = "";
        var i = 0;
        var n = source.length;
        while (i < n) {
            var ch = source.charAt(i);
            if (ch === "-" && source.charAt(i + 1) === "-" && source.charAt(i + 2) === "[" && source.charAt(i + 3) === "[") {
                var endBlock = source.indexOf("]]", i + 4);
                if (endBlock === -1) endBlock = n - 2;
                out += '<span class="hl-comment">' + escapeHtml(source.slice(i, endBlock + 2)) + "</span>";
                i = endBlock + 2;
                continue;
            }
            if (ch === "-" && source.charAt(i + 1) === "-") {
                var endLine = source.indexOf("\n", i);
                if (endLine === -1) endLine = n;
                out += '<span class="hl-comment">' + escapeHtml(source.slice(i, endLine)) + "</span>";
                i = endLine;
                continue;
            }
            if (ch === '"' || ch === "'") {
                var quote = ch;
                var j = i + 1;
                while (j < n) {
                    if (source.charAt(j) === "\\") { j += 2; continue; }
                    if (source.charAt(j) === quote) break;
                    j++;
                }
                out += '<span class="hl-string">' + escapeHtml(source.slice(i, j + 1)) + "</span>";
                i = Math.min(j + 1, n);
                continue;
            }
            if (/[0-9]/.test(ch)) {
                var k = i;
                while (k < n && /[0-9.xXa-fA-F]/.test(source.charAt(k))) k++;
                out += '<span class="hl-number">' + escapeHtml(source.slice(i, k)) + "</span>";
                i = k;
                continue;
            }
            if (/[a-zA-Z_]/.test(ch)) {
                var m = i;
                while (m < n && /[a-zA-Z0-9_]/.test(source.charAt(m))) m++;
                var word = source.slice(i, m);
                if (KEYWORDS.indexOf(word) !== -1) {
                    out += '<span class="hl-keyword">' + word + "</span>";
                } else if (BUILTINS.indexOf(word) !== -1) {
                    out += '<span class="hl-builtin">' + word + "</span>";
                } else {
                    var p = m;
                    while (p < n && /\s/.test(source.charAt(p))) p++;
                    out += source.charAt(p) === "(" ? '<span class="hl-func">' + word + "</span>" : escapeHtml(word);
                }
                i = m;
                continue;
            }
            out += escapeHtml(ch);
            i++;
        }
        return out;
    }

    function highlightAll() {
        var blocks = document.querySelectorAll(".code-block pre code");
        for (var i = 0; i < blocks.length; i++) blocks[i].innerHTML = highlightLua(blocks[i].textContent);
    }

    function copyFallback(text) {
        var area = document.createElement("textarea");
        area.value = text;
        area.setAttribute("readonly", "");
        area.style.cssText = "position:fixed;left:-9999px;top:0;opacity:0";
        document.body.appendChild(area);
        area.select();
        var ok = false;
        try { ok = document.execCommand("copy"); } catch (error) {}
        area.remove();
        return ok;
    }

    function bindCopy() {
        var buttons = document.querySelectorAll(".copy-btn");
        for (var i = 0; i < buttons.length; i++) {
            (function (button) {
                button.addEventListener("click", function () {
                    var target = document.getElementById(button.getAttribute("data-target"));
                    if (!target) return;
                    var text = target.textContent;
                    var copied = false;
                    function finish(ok) {
                        button.textContent = ok ? "Copied" : "Select & copy";
                        button.classList.toggle("copied", ok);
                        button.setAttribute("aria-live", "polite");
                        window.setTimeout(function () {
                            button.textContent = "Copy";
                            button.classList.remove("copied");
                        }, 1400);
                    }
                    if (navigator.clipboard && navigator.clipboard.writeText) {
                        try {
                            Promise.resolve(navigator.clipboard.writeText(text)).then(function () { finish(true); }).catch(function () {
                                copied = copyFallback(text);
                                finish(copied);
                            });
                        } catch (error) {
                            copied = copyFallback(text);
                            finish(copied);
                        }
                    } else {
                        copied = copyFallback(text);
                        finish(copied);
                    }
                });
            })(buttons[i]);
        }
    }

    function fold(text) {
        var result = String(text || "").toLowerCase();
        if (typeof result.normalize === "function") result = result.normalize("NFD").replace(/[\u0300-\u036f]/g, "");
        return result;
    }

    var pages = Array.prototype.slice.call(document.querySelectorAll(".page"));
    var navLinks = Array.prototype.slice.call(document.querySelectorAll(".nav-group a"));
    var navGroups = Array.prototype.slice.call(document.querySelectorAll(".nav-group"));
    var sidebar = document.getElementById("sidebar");
    var sidebarScrim = document.getElementById("sidebarScrim");
    var menuToggle = document.getElementById("menuToggle");
    var navEmpty = document.getElementById("navEmpty");
    var navPageCount = document.getElementById("navPageCount");
    var order = navLinks.map(function (link) { return link.getAttribute("href").slice(1); });
    var titles = {};
    var groupsByPage = {};
    var searchEntries = [];

    navLinks.forEach(function (link) {
        var id = link.getAttribute("href").slice(1);
        var title = link.textContent.trim();
        var group = link.closest(".nav-group");
        var groupHeading = group ? group.querySelector("h4") : null;
        var groupName = groupHeading ? groupHeading.textContent.trim() : "Docs";
        var page = document.getElementById(id);
        titles[id] = title;
        groupsByPage[id] = groupName;
        searchEntries.push({
            id: id,
            title: title,
            group: groupName,
            titleFolded: fold(title + " " + groupName),
            fullFolded: fold(title + " " + groupName + " " + (page ? page.textContent : ""))
        });
    });

    var pager = document.getElementById("pager");
    var tocElement = document.getElementById("toc");
    var crumbElement = document.getElementById("topbarCrumb");
    var currentTocItems = [];
    var searchInput = document.getElementById("search");
    var searchResults = document.getElementById("searchResults");
    var searchClear = document.getElementById("searchClear");
    var visibleMatches = [];
    var selectedSearchIndex = -1;

    function slugify(pageId, text, seen) {
        var slug = String(text).toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
        var base = pageId + "--" + (slug || "section");
        var id = base;
        var suffix = 2;
        while (document.getElementById(id) || seen[id]) id = base + "-" + suffix++;
        seen[id] = true;
        return id;
    }

    function setupHeadingAnchors() {
        var seen = {};
        pages.forEach(function (page) {
            var headings = page.querySelectorAll("h2, h3");
            for (var i = 0; i < headings.length; i++) {
                var heading = headings[i];
                if (heading.closest(".feature-card") || heading.closest(".showcase-card")) continue;
                if (!heading.id) heading.id = slugify(page.id, heading.textContent, seen);
                if (heading.querySelector(".heading-anchor")) continue;
                var button = document.createElement("button");
                button.type = "button";
                button.className = "heading-anchor";
                button.setAttribute("aria-label", "Copy link to " + heading.textContent.trim());
                button.title = "Copy a link to this section";
                button.textContent = "#";
                (function (target, anchorButton) {
                    anchorButton.addEventListener("click", function () {
                        var url = new URL(window.location.href);
                        url.hash = target.id;
                        if (window.history && window.history.pushState) {
                            window.history.pushState(null, "", url);
                            navigate();
                        } else {
                            window.location.hash = target.id;
                        }
                    });
                })(heading, button);
                heading.appendChild(button);
            }
        });
    }

    function updateActiveTocLink() {
        if (!currentTocItems.length) return;
        var offset = 110;
        var active = currentTocItems[0];
        for (var i = 0; i < currentTocItems.length; i++) {
            if (currentTocItems[i].heading.getBoundingClientRect().top <= offset) active = currentTocItems[i];
        }
        for (var j = 0; j < currentTocItems.length; j++) {
            var item = currentTocItems[j];
            var isActive = item === active;
            item.link.classList.toggle("active", isActive);
            if (isActive) item.link.setAttribute("aria-current", "location");
            else item.link.removeAttribute("aria-current");
        }
    }

    function renderToc(page) {
        currentTocItems = [];
        if (!tocElement || !page) return;
        var headings = page.querySelectorAll("h2, h3");
        var usable = [];
        for (var i = 0; i < headings.length; i++) {
            var heading = headings[i];
            if (heading.closest(".feature-card") || heading.closest(".showcase-card")) continue;
            if (heading.id) usable.push(heading);
        }
        if (usable.length < 2) {
            tocElement.innerHTML = "";
            tocElement.hidden = true;
            return;
        }
        tocElement.hidden = false;
        var html = '<div class="toc-title">On this page</div><ul class="toc-list">';
        for (var j = 0; j < usable.length; j++) {
            var heading = usable[j];
            var labelNode = heading.cloneNode(true);
            var anchorButton = labelNode.querySelector(".heading-anchor");
            if (anchorButton) anchorButton.remove();
            var label = escapeHtml(labelNode.textContent.trim());
            var className = heading.tagName === "H3" ? ' class="toc-sub"' : "";
            html += "<li" + className + '><a href="#' + escapeHtml(heading.id) + '" data-toc-id="' + escapeHtml(heading.id) + '">' + label + "</a></li>";
        }
        html += "</ul>";
        tocElement.innerHTML = html;
        var links = tocElement.querySelectorAll("a[data-toc-id]");
        for (var k = 0; k < links.length; k++) {
            (function (link) {
                var target = document.getElementById(link.getAttribute("data-toc-id"));
                if (!target) return;
                currentTocItems.push({ heading: target, link: link });
                link.addEventListener("click", function (event) {
                    event.preventDefault();
                    if (window.location.hash !== "#" + target.id) {
                        window.history.pushState(null, "", "#" + target.id);
                    }
                    target.scrollIntoView({ behavior: "smooth", block: "start" });
                    updateActiveTocLink();
                });
            })(links[k]);
        }
        updateActiveTocLink();
    }

    function renderCrumb(pageId) {
        if (!crumbElement) return;
        var groupNode = crumbElement.querySelector(".crumb-group");
        var pageNode = crumbElement.querySelector(".crumb-page");
        if (groupNode) groupNode.textContent = groupsByPage[pageId] || "Docs";
        if (pageNode) pageNode.textContent = titles[pageId] || pageId;
    }

    function renderPager(pageId) {
        if (!pager) return;
        var index = order.indexOf(pageId);
        var html = "";
        if (index > 0) {
            var prevId = order[index - 1];
            html += '<a class="pager-card prev" href="#' + escapeHtml(prevId) + '"><span class="pager-label">Previous</span><span class="pager-title">' + escapeHtml(titles[prevId]) + "</span></a>";
        } else {
            html += "<span></span>";
        }
        if (index >= 0 && index < order.length - 1) {
            var nextId = order[index + 1];
            html += '<a class="pager-card next" href="#' + escapeHtml(nextId) + '"><span class="pager-label">Next</span><span class="pager-title">' + escapeHtml(titles[nextId]) + "</span></a>";
        }
        pager.innerHTML = html;
    }

    function isMobileNavigation() {
        return window.matchMedia ? window.matchMedia("(max-width: 960px)").matches : window.innerWidth <= 960;
    }

    function setSidebarOpen(open) {
        if (!sidebar || !menuToggle || !isMobileNavigation()) open = false;
        if (sidebar) sidebar.classList.toggle("open", open);
        if (sidebarScrim) sidebarScrim.hidden = !open;
        if (menuToggle) {
            menuToggle.setAttribute("aria-expanded", open ? "true" : "false");
            menuToggle.setAttribute("aria-label", open ? "Close documentation navigation" : "Open documentation navigation");
        }
        document.body.classList.toggle("nav-open", open);
    }

    function filterNavigation(query) {
        var total = 0;
        for (var i = 0; i < navLinks.length; i++) {
            var show = !query || searchEntries[i].fullFolded.indexOf(query) !== -1;
            navLinks[i].hidden = !show;
            if (show) total++;
        }
        navGroups.forEach(function (group) {
            var groupLinks = group.querySelectorAll("a");
            var hasVisible = false;
            for (var i = 0; i < groupLinks.length; i++) if (!groupLinks[i].hidden) hasVisible = true;
            group.hidden = !hasVisible;
        });
        if (navEmpty) navEmpty.hidden = total > 0;
        if (navPageCount) navPageCount.textContent = query ? total + " of " + navLinks.length : navLinks.length + " pages";
    }

    function closeSearchResults() {
        if (searchResults) searchResults.hidden = true;
        selectedSearchIndex = -1;
    }

    function updateSelectedSearchResult() {
        if (!searchResults) return;
        var items = searchResults.querySelectorAll(".search-result-item");
        for (var i = 0; i < items.length; i++) {
            var selected = i === selectedSearchIndex;
            items[i].classList.toggle("is-selected", selected);
            items[i].setAttribute("aria-selected", selected ? "true" : "false");
            if (selected && items[i].scrollIntoView) items[i].scrollIntoView({ block: "nearest" });
        }
    }

    function selectSearchResult(id) {
        if (searchInput && searchInput.value) {
            searchInput.value = "";
            renderSearchResults();
        }
        closeSearchResults();
        if (searchInput) searchInput.blur();
        if (window.location.hash === "#" + id) navigate();
        else window.location.hash = id;
    }

    function renderSearchResults() {
        if (!searchInput || !searchResults) return;
        var query = fold(searchInput.value.trim());
        var searchWrap = document.getElementById("searchWrap");
        if (searchWrap) searchWrap.classList.toggle("has-query", !!searchInput.value);
        if (searchClear) searchClear.hidden = !searchInput.value;
        filterNavigation(query);
        if (!query) {
            closeSearchResults();
            return;
        }
        var matches = searchEntries.filter(function (entry) { return entry.fullFolded.indexOf(query) !== -1; });
        matches.sort(function (a, b) {
            var aScore = a.titleFolded.indexOf(query) === 0 ? 0 : (a.titleFolded.indexOf(query) !== -1 ? 1 : 2);
            var bScore = b.titleFolded.indexOf(query) === 0 ? 0 : (b.titleFolded.indexOf(query) !== -1 ? 1 : 2);
            return aScore - bScore || a.title.localeCompare(b.title);
        });
        visibleMatches = matches.slice(0, 12);
        if (!visibleMatches.length) {
            searchResults.innerHTML = '<div class="search-empty">No matching pages. Try a broader term.</div>';
            searchResults.hidden = false;
            selectedSearchIndex = -1;
            return;
        }
        selectedSearchIndex = 0;
        searchResults.innerHTML = visibleMatches.map(function (entry, index) {
            return '<a class="search-result-item' + (index === 0 ? " is-selected" : "") + '" role="option" aria-selected="' + (index === 0 ? "true" : "false") + '" href="#' + escapeHtml(entry.id) + '" data-search-id="' + escapeHtml(entry.id) + '">' +
                '<span>' + escapeHtml(entry.title) + '</span><span class="search-result-group">' + escapeHtml(entry.group) + "</span></a>";
        }).join("");
        searchResults.hidden = false;
    }

    function navigate() {
        var requestedId = decodeURIComponent((window.location.hash || "#about").slice(1));
        var target = document.getElementById(requestedId);
        var page = target && target.classList.contains("page") ? target : (target && target.closest ? target.closest(".page") : null);
        if (!page) {
            requestedId = "about";
            target = document.getElementById("about");
            page = target;
            if (window.location.hash !== "#about") window.history.replaceState(null, "", "#about");
        }
        pages.forEach(function (item) {
            var active = item === page;
            item.classList.toggle("active", active);
            item.setAttribute("aria-hidden", active ? "false" : "true");
        });
        navLinks.forEach(function (link) {
            var active = link.getAttribute("href") === "#" + page.id;
            link.classList.toggle("active", active);
            if (active) link.setAttribute("aria-current", "page");
            else link.removeAttribute("aria-current");
        });
        renderCrumb(page.id);
        renderPager(page.id);
        renderToc(page);
        setSidebarOpen(false);
        if (target && target !== page) {
            window.requestAnimationFrame(function () { target.scrollIntoView({ behavior: "smooth", block: "start" }); });
        } else {
            window.scrollTo(0, 0);
        }
    }

    function bindSidebar() {
        if (menuToggle) menuToggle.addEventListener("click", function () {
            setSidebarOpen(!sidebar.classList.contains("open"));
        });
        if (sidebarScrim) sidebarScrim.addEventListener("click", function () { setSidebarOpen(false); });
        navLinks.forEach(function (link) {
            link.addEventListener("click", function () {
                setSidebarOpen(false);
                if (searchInput && searchInput.value) {
                    searchInput.value = "";
                    renderSearchResults();
                }
            });
        });
        window.addEventListener("resize", function () {
            if (!isMobileNavigation()) setSidebarOpen(false);
        });
    }

    function bindSearch() {
        if (!searchInput) return;
        searchInput.addEventListener("input", renderSearchResults);
        searchInput.addEventListener("focus", function () { if (searchInput.value.trim()) renderSearchResults(); });
        searchInput.addEventListener("keydown", function (event) {
            if (event.key === "Escape") {
                if (searchInput.value) {
                    searchInput.value = "";
                    renderSearchResults();
                } else {
                    closeSearchResults();
                    searchInput.blur();
                }
            } else if (event.key === "ArrowDown" && !searchResults.hidden && visibleMatches.length) {
                event.preventDefault();
                selectedSearchIndex = (selectedSearchIndex + 1) % visibleMatches.length;
                updateSelectedSearchResult();
            } else if (event.key === "ArrowUp" && !searchResults.hidden && visibleMatches.length) {
                event.preventDefault();
                selectedSearchIndex = (selectedSearchIndex - 1 + visibleMatches.length) % visibleMatches.length;
                updateSelectedSearchResult();
            } else if (event.key === "Enter" && !searchResults.hidden && visibleMatches.length) {
                event.preventDefault();
                var selected = visibleMatches[Math.max(0, selectedSearchIndex)];
                if (selected) selectSearchResult(selected.id);
            }
        });
        if (searchResults) searchResults.addEventListener("click", function (event) {
            var item = event.target.closest("[data-search-id]");
            if (!item) return;
            event.preventDefault();
            selectSearchResult(item.getAttribute("data-search-id"));
        });
        if (searchClear) searchClear.addEventListener("click", function () {
            searchInput.value = "";
            renderSearchResults();
            searchInput.focus();
        });
        document.addEventListener("click", function (event) {
            var wrap = document.getElementById("searchWrap");
            if (wrap && !wrap.contains(event.target)) closeSearchResults();
        });
        document.addEventListener("keydown", function (event) {
            if (event.key === "Escape") {
                if (sidebar && sidebar.classList.contains("open")) setSidebarOpen(false);
                if (!searchResults.hidden) closeSearchResults();
                return;
            }
            var active = document.activeElement;
            var tag = active ? active.tagName : "";
            if (tag === "INPUT" || tag === "TEXTAREA" || tag === "SELECT" || (active && active.isContentEditable)) return;
            if (event.key === "/" || ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === "k")) {
                event.preventDefault();
                searchInput.focus();
                searchInput.select();
            }
        });
    }

    function bindTheme() {
        var root = document.documentElement;
        var savedTheme = null;
        try { savedTheme = window.localStorage.getItem("eazy-docs-theme"); } catch (error) {}
        if (savedTheme === "light" || savedTheme === "dark") root.setAttribute("data-theme", savedTheme);
        var button = document.getElementById("themeToggle");
        if (!button) return;
        button.addEventListener("click", function () {
            var next = root.getAttribute("data-theme") === "dark" ? "light" : "dark";
            root.setAttribute("data-theme", next);
            button.setAttribute("aria-label", "Switch to " + (next === "dark" ? "light" : "dark") + " theme");
            try { window.localStorage.setItem("eazy-docs-theme", next); } catch (error) {}
        });
    }

    function loadShowcase() {
        var status = document.getElementById("showcase-status");
        if (!status) return;
        var url = "https://raw.githubusercontent.com/akiradv/eazyuilib/main/example.lua";
        if (typeof fetch !== "function") {
            status.textContent = "example.lua is in the repository root. Open the repository to view it.";
            return;
        }
        fetch(url).then(function (response) {
            if (!response.ok) throw new Error("Unable to check example.lua");
            return response.text();
        }).then(function () {
            status.textContent = "example.lua is available in the repository.";
        }).catch(function () {
            status.textContent = "Could not check example.lua from this preview. Open the repository to verify it.";
        });
    }

    function init() {
        setupHeadingAnchors();
        highlightAll();
        bindCopy();
        bindSidebar();
        bindSearch();
        bindTheme();
        loadShowcase();
        window.addEventListener("scroll", updateActiveTocLink, { passive: true });
        window.addEventListener("hashchange", navigate);
        filterNavigation("");
        navigate();
    }

    if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", init);
    else init();
})();