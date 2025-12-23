# **************************************************************************** #
#                                                                              #
#                                                         ::::::::             #
#    Makefile                                           :+:    :+:             #
#                                                      +:+                     #
#    By: hkhoshne <hkhoshne@student.codam.nl>         +#+                      #
#                                                    +#+                       #
#    Created: 2025/11/14 13:12:05 by hkhoshne      #+#    #+#                  #
#    Updated: 2025/11/14 13:12:06 by hkhoshne      ########   odam.nl          #
#                                                                              #
# **************************************************************************** #

NAME = philo

CC = cc
CFLAGS = -Wall -Wextra -Werror -pthread

SRCS = src/main.c \
       src/init.c \
       src/init_mutexes.c \
       src/utils.c \
       src/validate.c \
       src/time.c \
       src/routine.c \
       src/monitor.c \
       src/cleanup.c

OBJS = $(SRCS:.c=.o)

all: $(NAME)

$(NAME): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(NAME)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re
