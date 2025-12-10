# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: rgerman- <rgerman-@student.42madrid.com    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/10/14 14:46:00 by rgerman-          #+#    #+#              #
#    Updated: 2025/10/17 16:50:47 by rgerman-         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

CC			= cc
CFLAGS		= -Wall -Wextra -Werror

SRCS		= get_next_line.c \
		  get_next_line_utils.c

SRCS_BONUS	= get_next_line_bonus.c \
		  get_next_line_utils_bonus.c

OBJS		= $(SRCS:.c=.o)
OBJS_BONUS	= $(SRCS_BONUS:.c=.o)

HEADERS			= get_next_line.h
HEADERS_BONUS	= get_next_line_bonus.h

all: $(OBJS)

%.o: %.c $(HEADERS)
	@$(CC) $(CFLAGS) -c $< -o $@

bonus: $(OBJS_BONUS)

%_bonus.o: %_bonus.c $(HEADERS_BONUS)
	@$(CC) $(CFLAGS) -c $< -o $@

clean:
	@rm -f $(OBJS) $(OBJS_BONUS) a.out

fclean: clean

re: fclean all

.PHONY: all bonus clean fclean re
