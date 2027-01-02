# GitHub Starter Course — SMK Negeri 1 Kediri (GitHub Classroom)

Repo tugas GitHub Classroom organisasi SMK-Negeri-1-Kediri, dibuat dari template
`SMK-Negeri-1-Kediri/github-starter-course`. Isi di bawah garis pemisah adalah materi
kursus "The Basics of GitHub" bawaan template (bahasa Inggris), bukan karya siswa.
README ini sumber materi resmi repo; branch pengerjaan adalah `main`.
Branch `first-draft-content` adalah branch yatim bawaan Classroom (tanpa
leluhur bersama dengan `main`, hanya berisi README versi lain): **jangan**
memakai atau membuka pull request dari branch itu; nasibnya menunggu
keputusan pengelola.

- Status: belum terverifikasi ada karya siswa di repo ini; konteks kelas/status
  tugas final menunggu pengelola (lihat issue audit).
- Lisensi: belum ditetapkan — materi kursus adalah milik pihak ketiga, lihat issue audit.

## Peta belajar (Bahasa Indonesia)

1. Baca materi "The Basics of GitHub" di bawah garis pemisah.
2. Pahami glosarium di bawah, lalu kerjakan checklist penyelesaian.
3. Sumber tambahan ada di bagian "Resources" materi; seluruh tautan eksternal README
   dicek hidup dan diganti URL kanonisnya pada 2 Januari 2027.

## Checklist penyelesaian (usulan, guru dapat mengubah)

- [ ] Buat branch dari `main` (bisa lewat web UI GitHub, instalasi Git lokal
      tidak wajib untuk tugas dasar ini).
- [ ] Buat file refleksi Markdown (contoh nama `refleksi.md` bila guru tidak
      menentukan nama lain) berisi: yang dipelajari, yang masih membingungkan,
      dan satu contoh tindakan Git/GitHub yang sudah dicoba.
- [ ] Commit file refleksi dengan pesan jelas, lalu buka pull request ke `main`
      dan sebutkan guru/reviewer tujuan sesuai arahan kelas.
- [ ] Tunggu review; perbaiki bila diminta. Profile README dan repo latihan baru
      pada "Optional next steps" bersifat pengayaan, bukan syarat di checklist ini.

> Privasi: jangan cantumkan NIS, nilai, kontak, alamat, jadwal pribadi, token,
> atau kata sandi di refleksi, profile README, issue, maupun repo latihan.
> Lihat `CONTRIBUTING.md` dan `SECURITY.md`. Untuk repo latihan, pilih privat
> bila isinya belum siap publik.

## Glosarium singkat

| Istilah | Arti praktis |
| --- | --- |
| Repository (repo) | Folder proyek di GitHub beserta riwayat perubahannya. |
| Clone | Menyalin repo ke komputer sendiri. |
| Commit | Menyimpan checkpoint perubahan dengan pesan. |
| Push | Mengirim commit lokal ke GitHub. |
| Branch | Jalur pengerjaan terpisah dari `main`. |
| Fork | Salinan repo milik orang/organisasi lain ke akun sendiri. |
| Pull request (PR) | Usulan menggabungkan branch, untuk ditinjau guru/reviewer. |
| Issue | Catatan tugas/bug/usulan yang bisa dilacak. |
| README | Dokumen penjelasan utama repo. |

## Langkah praktik terbimbing

1. **Buka / clone repo ini.** Web: buka repo ini di GitHub.
   CLI: `git clone <URL-repo-ini>` lalu masuk ke foldernya.
2. **Buat branch dari `main`** bila diminta guru.
   CLI: `git switch -c refleksi`.
3. **Buat `refleksi.md`** sesuai checklist di atas; nama panggilan
   saja, tanpa NIS/kontak/nilai atau data pribadi lain.
4. **Commit dan push.** Web: tombol "Commit changes" dengan pesan
   jelas. CLI: `git add refleksi.md`,
   `git commit -m "Tambah refleksi"`, `git push -u origin refleksi`.
5. **Pull request ke `main`** dan sebutkan guru/reviewer tujuan sesuai
   arahan kelas; tunggu tinjauan sebelum menggabungkan.

Jangan commit token/kata sandi atau file `.env`; bila terlanjur, ikuti
[SECURITY.md](SECURITY.md) dan jangan melaporkannya lewat issue publik.

## Atribusi dan lisensi materi

Materi kursus berbahasa Inggris di bawah garis pemisah adalah materi
"The Basics of GitHub" dari GitHub (pihak ketiga), bukan karya siswa
atau sekolah. Repo ini sengaja tidak memuat berkas `LICENSE` atas
materi itu; status lisensi final (atau keputusan memprivatkan/
mengarsipkan repo bila tugas selesai) menunggu pengelola organisasi.
Tambahan lokal berbahasa Indonesia di atas garis pemisah adalah
dokumen pengelola repo.

---

## :wave: The Basics of GitHub

### 🤓 Course overview and learning outcomes

The goal of this course is to give you a brief introduction to GitHub. We’ll also provide you with materials for further learning and a few ideas to get you started on our platform. 🚀

### :octocat: Git and GitHub

Git is a **distributed Version Control System (VCS)**, which means it is a useful tool for easily tracking changes to your code, collaborating, and sharing. With Git you can track the changes you make to your project so you always have a record of what you’ve worked on and can easily revert back to an older version if need be. It also makes working with others easier—groups of people can work together on the same project and merge their changes into one final source!

GitHub is a way to use the same power of Git all online with an easy-to-use interface. It’s used across the software world and beyond to collaborate and maintain the history of projects.

GitHub is home to some of the most advanced technologies in the world. Whether you're visualizing data or building a new game, there's a whole community and set of tools on GitHub that can get you to the next step. This course starts with the basics of GitHub, but we'll dig into the rest later.

### :octocat: Understanding the GitHub flow

The GitHub flow is a lightweight workflow that allows you to experiment and collaborate on your projects easily, without the risk of losing your previous work.

#### Repositories

A repository is where your project work happens--think of it as your project folder. It contains all of your project’s files and revision history.  You can work within a repository alone or invite others to collaborate with you on those files.

#### Cloning

When a repository is created with GitHub, it’s stored remotely in the ☁️. You can clone a repository to create a local copy on your computer and then use Git to sync the two. This makes it easier to fix issues, add or remove files, and push larger commits. You can also use the editing tool of your choice as opposed to the GitHub UI. Cloning a repository also pulls down all the repository data that GitHub has at that point in time, including all versions of every file and folder for the project! This can be helpful if you experiment with your project and then realize you liked a previous version more. 
To learn more about cloning, read ["Cloning a Repository"](https://docs.github.com/en/repositories/creating-and-managing-repositories/cloning-a-repository). 

#### Committing and pushing
**Committing** and **pushing** are how you can add the changes you made on your local machine to the remote repository in GitHub. That way your instructor and/or teammates can see your latest work when you’re ready to share it. You can make a commit when you have made changes to your project that you want to “checkpoint.” You can also add a helpful **commit message** to remind yourself or your teammates what work you did (e.g. “Added a README with information about our project”).

Once you have a commit or multiple commits that you’re ready to add to your repository, you can use the push command to add those changes to your remote repository. Committing and pushing may feel new at first, but we promise you’ll get used to it 🙂

### 💻 GitHub terms to know

#### Repositories (istilah)
We mentioned repositories already, they are where your project work happens, but let’s talk a bit more about the details of them! As you work more on GitHub you will have many repositories which may feel confusing at first. Fortunately, your ["GitHub dashboard"](https://docs.github.com/en/account-and-profile/get-started/personal-dashboard-quickstart) helps to easily navigate to your repositories and see useful information about them. Make sure you’re logged in to see it!

Repositories also contain **README**s. You can add a README file to your repository to tell other people why your project is useful, what they can do with your project, and how they can use it. We are using this README to communicate how to learn Git and GitHub with you. 😄 
To learn more about repositories read ["Creating, Cloning, and Archiving Repositories](https://docs.github.com/en/repositories/creating-and-managing-repositories/about-repositories) and ["About README's"](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-readmes). 

#### Branches
You can use branches on GitHub to isolate work that you do not want merged into your final project just yet. Branches allow you to develop features, fix bugs, or safely experiment with new ideas in a contained area of your repository. Typically, you might create a new branch from the default branch of your repository—main. This makes a new working copy of your repository for you to experiment with. Once your new changes have been reviewed by a teammate, or you are satisfied with them, you can merge your changes into the default branch of your repository.
To learn more about branching, read ["About Branches"](https://docs.github.com/en/pull-requests/reference/branches).

#### Forks
A fork is another way to copy a repository, but is usually used when you want to contribute to someone else’s project. Forking a repository allows you to freely experiment with changes without affecting the original project and is very popular when contributing to open source software projects!
To learn more about forking, read ["Fork a repo"](https://docs.github.com/en/pull-requests/how-tos/work-with-forks/fork-a-repo)

#### Pull requests
When working with branches, you can use a pull request to tell others about the changes you want to make and ask for their feedback. Once a pull request is opened, you can discuss and review the potential changes with collaborators and add more changes if need be. You can add specific people as reviewers of your pull request which shows you want their feedback on your changes! Once a pull request is ready-to-go, it can be merged into your main branch.
To learn more about pull requests, read ["About Pull Requests"](https://docs.github.com/en/pull-requests/reference/pull-requests). 


#### Issues
Issues are a way to track enhancements, tasks, or bugs for your work on GitHub. Issues are a great way to keep track of all the tasks you want to work on for your project and let others know what you plan to work on. You can also use issues to tell a favorite open source project about a bug you found or a feature you think would be great to add!

For larger projects, you can keep track of many issues on a project board. GitHub Projects help you organize and prioritize your work and you can read more about them [in this "About Project boards document](https://docs.github.com/en/issues/planning-and-tracking-with-projects). You likely won’t need a project board for your assignments, but once you move on to even bigger projects, they’re a great way to organize your team’s work!
You can also link together pull requests and issues to show that a fix is in progress and to automatically close the issue when someone merges the pull request.
To learn more about issues and linking them to your pull requests, read ["About Issues"](https://docs.github.com/en/issues/tracking-your-work-with-issues/learning-about-issues/about-issues). 

#### Your user profile

Your profile page tells people the story of your work through the repositories you're interested in, the contributions you've made, and the conversations you've had. You can also give the world a unique view into who you are with your profile README. You can use your profile to let future employers know all about you! 
To learn more about your user profile and adding and updating your profile README, read ["Managing Your Profile README"](https://docs.github.com/en/account-and-profile/how-tos/profile-customization/managing-your-profile-readme). 

#### Using markdown on GitHub

You might have noticed already, but you can add some fun styling to your issues, pull requests, and files. ["Markdown"](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax) is an easy way to style your issues, pull requests, and files with some simple syntax. This can be helpful to organize your information and make it easier for others to read. You can also drop in gifs and images to help convey your point!
To learn more about using GitHub’s flavor of markdown, read ["Basic Writing and Formatting Syntax"](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax). 

#### Engaging with the GitHub community

The GitHub community is vast. There are many types of people who use GitHub in their day to day—students like you, professional developers, hobbyists working on open source projects, and explorers who are just jumping into the world of software development on their own. There are many ways you can interact with the larger GitHub community, but here are three places where you can start. 

##### Starring repositories

If you find a repository interesting or you want to keep track of it, star it! When you star a repository it’s also used as a signal to surface better recommendations on github.com/explore. If you’d like to get back to your starred repositories you can do so via your user profile. 
To learn  more about starring repositories, read ["Saving Repositories with Stars"](https://docs.github.com/en/get-started/exploring-projects-on-github/saving-repositories-with-stars). 

##### Following users

You can follow people on GitHub to receive notifications about their activity and discover projects in their communities. When you follow a user, their public GitHub activity will show up on your dashboard so you can see all the cool things they are working on. 
To learn more about following users, read ["Following People"](https://docs.github.com/en/get-started/exploring-projects-on-github/following-people).

##### Browsing GitHub Explore

GitHub Explore is a great place to do just that … explore :smile: You can find new projects, events, and developers to interact with.

You can check out the GitHub Explore website [at github.com/explore](https://github.com/explore). The more you interact with GitHub the more tailored your Explore view will be. 

### 📝 Optional next steps

* Open a pull request and let your teacher know that you’ve finished this course.  
* Create a new markdown file in this repository. Let them know what you learned and what you are still confused about! Experiment with different styles!
* Create your profile README. Let the world know a little bit more about you! What are you interested in learning? What are you working on? What's your favorite hobby? Learn more about creating your profile README in the document, ["Managing Your Profile README"](https://docs.github.com/en/account-and-profile/how-tos/profile-customization/managing-your-profile-readme).
* Go to your user dashboard and create a new repository. Experiment with the features within that repository to familiarize yourself with them. 
* [Let us know what you liked or didn’t like about the content of this course](https://support.github.com/). What would you like to see more of? What would be interesting or helpful to your learning journey? 

### 📚  Resources
* [A short video explaining what GitHub is](https://www.youtube.com/watch?v=w3jLJU7DT5E&feature=youtu.be) 
* [Git and GitHub learning resources](https://docs.github.com/en/get-started/start-your-journey/git-and-github-learning-resources) 
* [Understanding the GitHub flow](https://docs.github.com/en/get-started/using-github/github-flow)
* [How to use GitHub branches](https://www.youtube.com/watch?v=H5GJfcp3p4Q&feature=youtu.be)
* [Interactive Git training materials](https://githubtraining.github.io/training-manual/#/01_getting_ready_for_class)
* [GitHub Skills](https://skills.github.com/) (pengganti GitHub Learning Lab yang sudah pensiun)
* [Education community forum](https://github.com/orgs/community/discussions/categories/github-education/)
* [GitHub community forum](https://github.com/orgs/community/discussions/)
