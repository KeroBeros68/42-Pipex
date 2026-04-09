.SILENT:
.ONESHELL:
SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

# **************************************************************************** #
#                                   COLORS                                     #
# **************************************************************************** #

GREEN   := \033[0;32m
RED     := \033[0;31m
YELLOW  := \033[0;33m
BLUE    := \033[0;34m
MAGENTA := \033[0;35m
CYAN    := \033[0;36m
RESET   := \033[0m

ECHO    := echo -e

# **************************************************************************** #
#                                  VARIABLES                                   #
# **************************************************************************** #

# Output Name
NAME = pipex

# Directories
OBJ_DIR = Obj

GIT_LIBFT = https://github.com/KeroBeros68/42-libft.git
LIBFT = 42-libft/libft.a

SRCS =
		

BONUS_SRCS = 

INCLUDES = push_swap.h

# Compilation
CC = cc
CFLAGS = -Wall -Werror -Wextra -g3 -I.

# Object name
OBJS = $(addprefix $(OBJ_DIR)/, $(notdir $(SRCS:.c=.o)))
OBJSBONUS = $(patsubst %.c,$(OBJ_DIR)/bonus_%.o,$(BONUS_SRCS))

#
TOTAL := $(words $(OBJS))
CURRENT := 0

TOTAL_BONUS := $(words $(OBJSBONUS))
CURRENT_BONUS := 0

# **************************************************************************** #
#									.PHONY									   #
# **************************************************************************** #

.PHONY: help cleanlibft clean fclean re \
		st add _commit push_feat push_fix push_refactor \
		push_docs push_style push_chore test \
		 push_release push_test

# **************************************************************************** #
#									Help								  	   #
# **************************************************************************** #

# Show available make commands.


# **************************************************************************** #
#									Rules									   #
# **************************************************************************** #

# ###		APP RULES 		### #

all: $(NAME) bonus

$(NAME): libft $(OBJS) 
	$(ECHO) "$(CYAN)Création du programme $(NAME)...$(RESET) "
	if cc -o $@ $(OBJS) $(LIBFT) 2>/dev/null; then \
		$(ECHO) "$(GREEN)✓$(RESET)"; \
	else \
		$(ECHO) "$(RED)✗$(RESET)"; \
		cc -o $@ $(OBJS); \
	fi

$(OBJ_DIR)/bonus_%.o: %.c $(INCLUDES) | $(OBJ_DIR)
	$(eval CURRENT_BONUS=$(shell echo $$(($(CURRENT_BONUS)+1))))
	$(ECHO) "$(CYAN)[bonus %2d/%2d]$(RESET) %-30s " $(CURRENT_BONUS) $(TOTAL_BONUS) $(notdir $<)
	if $(CC) $(CFLAGS) -c $< -o $@ 2>/dev/null; then \
		$(ECHO) "$(GREEN)✓$(RESET)"; \
	else \
		$(ECHO) "$(RED)✗$(RESET)"; \
		$(CC) $(CFLAGS) -c $< -o $@; \
	fi

$(OBJ_DIR)/%.o: %.c $(INCLUDES) | $(OBJ_DIR)
	$(eval CURRENT=$(shell echo $$(($(CURRENT)+1))))
	$(ECHO) "$(CYAN)[%2d/%2d]$(RESET) %-30s " $(CURRENT) $(TOTAL) $(notdir $<)
	if $(CC) $(CFLAGS) -c $< -o $@ 2>/dev/null; then \
		$(ECHO) "$(GREEN)✓$(RESET)"; \
	else \
		$(ECHO) "$(RED)✗$(RESET)"; \
		$(CC) $(CFLAGS) -c $< -o $@; \
	fi

$(OBJ_DIR): 
	$(ECHO) "$(CYAN)Création du répertoire $(OBJ_DIR)...$(RESET) "
	if mkdir -p $(OBJ_DIR) 2>/dev/null; then \
		$(ECHO) "$(GREEN)✓$(RESET)"; \
	else \
		$(ECHO) "$(RED)✗$(RESET)"; \
		mkdir -p $(OBJ_DIR); \
	fi

libft:
	if [ -d "42-libft" ]; then \
		cd 42-libft && make; \
	else \
		git clone $(GIT_LIBFT)  && cd 42-libft && make; \
	fi


# Reinstall from a clean state.
re: fclean install

# ###		CLEAN RULES 		### #

clean: cleanLibft
	$(ECHO) "$(CYAN)Suppression de $(OBJ_DIR)...$(RESET) "
	if [ -d "$(OBJ_DIR)" ]; then \
		rm -rf $(OBJ_DIR) && \
		$(ECHO) "$(GREEN)✓ Fichiers objets supprimés$(RESET)"; \
	else \
		$(ECHO) "$(YELLOW)⚠ Rien à nettoyer$(RESET)"; \
	fi

cleanLibft:
	$(ECHO) "$(CYAN)Suppression de 42-libft...$(RESET) "
	if [ -d "42-libft" ]; then \
		rm -rf 42-libft && \
		$(ECHO) "$(GREEN)✓ Dossier 42-libft supprimés$(RESET)"; \
	else \
		$(ECHO) "$(YELLOW)⚠ Rien à nettoyer$(RESET)"; \
	fi

fclean: clean
	printf "$(CYAN)Suppression de $(NAME)...$(RESET) "
	if rm $(NAME) 2>/dev/null; then \
		$(ECHO) "$(GREEN)✓$(RESET)"; \
	else \
		$(ECHO) "$(YELLOW)⚠ Déjà supprimée$(RESET)"; \
	fi
	printf "$(CYAN)Suppression de $(NAME_BONUS)...$(RESET) "
	if rm $(NAME_BONUS) 2>/dev/null; then \
		$(ECHO) "$(GREEN)✓$(RESET)"; \
	else \
		$(ECHO) "$(YELLOW)⚠ Déjà supprimée$(RESET)"; \
	fi


# ###		GIT RULES 		### #

# Show git working tree status.
st:
	git status

# Stage all current changes.
add:
	$(ECHO) "$(CYAN)--- Status ---$(RESET)"
	git status -s
	git add .
	$(ECHO) "$(GREEN)✔ Files added.$(RESET)"
	git status -s
	$(ECHO) "$(GREEN)✔ Done$(RESET)\n"

# Test, commit, and push changes.
_commit: add
	BRANCH=$$(git branch --show-current);
	if [ -z "$(M)" ]; then
		$(ECHO) "$(RED)Error: Le message du commit (M) est vide !$(RESET)";
		exit 1;
	fi
	git commit -m "$(TYPE): $(M)"
	git push --set-upstream origin $(BRANCH)
	$(ECHO) "$(GREEN)🚀 Successful push ($(TYPE)).$(RESET)\n"

# Commit and push a release.
push_release:
	$(MAKE) _commit TYPE=feat M="$(M)"

# Commit and push a feature.
push_feat:
	$(MAKE) _commit TYPE=feat M="$(M)"

# Commit and push a fix.
push_fix:
	$(MAKE) _commit TYPE=fix M="$(M)"

# Commit and push a refactor.
push_refactor:
	$(MAKE) _commit TYPE=refactor M="$(M)"

# Commit and push documentation.
push_docs:
	$(MAKE) _commit TYPE=docs M="$(M)"

# Commit and push style changes.
push_style:
	$(MAKE) _commit TYPE=style M="$(M)"

# Commit and push maintenance changes.
push_chore:
	$(MAKE) _commit TYPE=chore M="$(M)"

# Commit and push test changes.
push_test:
	$(MAKE) _commit TYPE=test M="$(M)"
