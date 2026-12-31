# Overview
## Structure Overview
```
        .
        ├── assets/
        ├── docs/
        ├── modules/
        ├── .gitignore
        ├── devenv.lock
        ├── devenv.nix
        ├── devenv.yaml
        ├── flake.lock
        ├── flake.nix
        └── README.md
```
## Assets
Pictures of the project are stored here. Self explanatory.
    
## Docs
Documentation of the project and misc pictures are stored here

## Modules
The modules are broken down into four categorie: "apps","core","desktop","hosts". Apps is a collection of flake-part modules that dictate the apps on the codebase. Core is a collection of flake-parts modules that dictate the core functionalities of the codebase such as wifi and bluetooth. Desktop is a collection of flake-parts modules that dictate the desktop functions. And lastly, hosts is a collection of flake part modules that specifically describe a system (such as blackmesa). These flake-part modules are a mix of "nixosModules" and "homeModules" and the nixosModules are denotated by ```default.nix``` and the homeModules by ```home.nix```.

There are "master" files such as ```core.nix``` that import modules and add packages that need to be grouped together for logic. The ```core_apps.nix``` is a collection of home apps (declared in nixosModules) and ```core.nix``` is a collection of system software (stuff like bluetooth); these are the "master" files not in the hosts modules as they are fairly universal. 

In the hosts module, the hosts are defined and master files are defined to wrap together apps and software. The final system modules that really wrap everything together are found in the name of the system slash ```system modules``` and contain the true master files for nixosModules and homeModules. In which, the system name ```.nix``` file is the defined system that the flake creates and all its desired imports wrapped together in a bow.
    

## Others
The other files such as the ```flake.*``` and ```devenv.*``` are used to orchestrate the development and deployment enviroment. Devenv is my solution to the clunkiness of ```shell.nix```'s and are used in the project for formatting the nix code on git commit. The ```flake.*``` is used as an entrypoint to the codebase and uses [import-tree](https://github.com/denful/import-tree) and [flake-parts](https://flake.parts/) to support the dendritic pattern of this codebase. 

The dendritic pattern is inspired from this [video](https://www.youtube.com/watch?v=-TRbzkw6Hjs) and this [video](https://www.youtube.com/watch?v=_R1odY2EW_o&t=926s). I used [import-tree](https://github.com/denful/import-tree), [flake-parts](https://flake.parts/), [home-manager](https://wiki.nixos.org/wiki/Home_Manager), [stylix](https://github.com/nix-community/stylix) to construct this project. I also used the flake for [noctalia-v5](https://github.com/noctalia-dev/noctalia) and [mangowm](https://github.com/mangowm/mango) for the desktop enviroment and shell. Look in the rest of the codebase for any other software I may use as this is an overview. There exist package-by-package breakdowns and notes for tricky to read slash specific to use software.

I do not think I need to explain anything in the ```.gitignore``` or in the ```README.md```