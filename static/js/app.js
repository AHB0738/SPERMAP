(() => {

    const button = document.getElementById("languageToggle");

    const savedLanguage =
        localStorage.getItem("spermap-language") || "en";

    function setLanguage(language) {

        document.documentElement.lang = language;

        document.querySelectorAll("[data-en][data-fr]")
            .forEach(element => {
                element.textContent =
                    element.getAttribute("data-" + language);
            });

        if (button) {
            button.textContent =
                language === "en" ? "FR" : "EN";
        }

        localStorage.setItem(
            "spermap-language",
            language
        );
    }

    if (button) {
        button.addEventListener("click", () => {
            const next =
                document.documentElement.lang === "en"
                    ? "fr"
                    : "en";

            setLanguage(next);
        });
    }

    setLanguage(savedLanguage);

})();
