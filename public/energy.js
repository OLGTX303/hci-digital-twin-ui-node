(function(){
  const sidebar = document.querySelector('.sidebar');
  const toggle = document.getElementById('energySidebarToggle');
  if(!sidebar || !toggle) return;
  toggle.addEventListener('click', () => {
    if(window.innerWidth <= 1100){
      sidebar.classList.toggle('is-open');
      return;
    }
    sidebar.classList.toggle('is-collapsed');
  });
})();
