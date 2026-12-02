const reviewForm = document.getElementById("review-form");

reviewForm.addEventListener("submit", function (event) {
    event.preventDefault();

    const houseId = new FormData(reviewForm).get("houseId");
    const selectedHouse = houses.find(house => String(house.id) === houseId);

    if (!selectedHouse) {
        document.getElementById("review-status").textContent =
            "Выберите дом из списка.";
        return;
    }

    // Здесь создаём объект отзыва и сохраняем его в localStorage.
    // В объект отзыва добавляем поле: houseId: selectedHouse.id
});
