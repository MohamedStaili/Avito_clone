import consumer from "./consumer"

consumer.subscriptions.create("NotificationChannel", {
  connected() {
    console.log("Connected to NotificationChannel");
  },

  disconnected() {
    console.log("Disconnected from NotificationChannel");
  },

  received(data) {
    if (data.action === "new_notification") {
      // Badge update
      let notificationCount = data.message;
      const notificationBadge = document.querySelector(".nav-link .badge");
      if (notificationBadge) {
        notificationBadge.textContent = notificationCount;
      } else {
        const bellIcon = document.querySelector(".nav-link i.fa-bell");
        if (bellIcon) {
          const newBadge = document.createElement("span");
          newBadge.classList.add("badge", "bg-danger", "ms-2");
          newBadge.textContent = notificationCount;
          bellIcon.after(newBadge);
        }
      }
      console.log("Notification reçue :", data);
      // Inject message into modal
      const modalContent = document.getElementById("notificationsContent");
      if (modalContent) {
        const newNotif = document.createElement("div");
        newNotif.classList.add("alert", "alert-info", "mb-2");
        newNotif.innerText = data.body || "Nouvelle notification";
        modalContent.prepend(newNotif);
      }
  
      console.log(`Nouvelle notification : ${data.body}`);
    }
  }
  
});
