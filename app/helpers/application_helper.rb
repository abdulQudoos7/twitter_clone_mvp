module ApplicationHelper
  def app_shell_classes
    logged_in? ? "min-h-screen bg-slate-50 text-slate-950" : "min-h-screen bg-[radial-gradient(circle_at_top,_rgba(56,189,248,0.18),_transparent_30%),linear-gradient(180deg,_#0f172a_0%,_#111827_55%,_#0b1220_100%)] text-white"
  end

  def nav_item_classes(active)
    active ? "rounded-full bg-sky-100 px-4 py-3 font-semibold text-sky-700" : "rounded-full px-4 py-3 font-semibold text-slate-700 transition hover:bg-slate-100"
  end

  def avatar_badge(user, size: "h-12 w-12")
    content_tag(:div, class: "#{size} rounded-full bg-gradient-to-br #{user.avatar_theme} flex items-center justify-center text-sm font-black uppercase text-white shadow-md") do
      user.name.to_s.split.map(&:first).join.first(2)
    end
  end

  def profile_stat(value, label)
    content_tag(:div, class: "rounded-2xl bg-slate-50 px-4 py-3") do
      content_tag(:p, value, class: "text-xl font-black text-slate-950") +
        content_tag(:p, label, class: "mt-1 text-xs uppercase tracking-[0.2em] text-slate-500")
    end
  end

  def follow_button_for(user)
    return if user == current_user

    if current_user.following?(user)
      button_to "Following", user_follow_path(user), method: :delete, class: "rounded-full border border-slate-300 px-4 py-2 text-sm font-semibold text-slate-700 transition hover:border-rose-200 hover:bg-rose-50 hover:text-rose-600"
    else
      button_to "Follow", user_follow_path(user), class: "rounded-full bg-slate-950 px-4 py-2 text-sm font-semibold text-white transition hover:bg-slate-800"
    end
  end
end
