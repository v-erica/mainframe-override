
-- 1. Get the username of the person who made the post about EmptyStack in forum_posts.
    
    -- My query:
    select * from forum_posts where content ILIKE '%emptystack%' and date between '2048-04-01' and '2048-04-30';

-- 2. Get the last name of the person associated with that username in forum_accounts.

    -- My query:
    select * from forum_posts a left join forum_accounts b ON a.author = b.username  where content ILIKE '%emptystack%' and date between '2048-04-01' and '2048-04-30' and author = 'smart-money-44';

    -- Result:
    id   |     title     |                                                                                              content                                                                                               |        date         |     author     |    username    | first_name | last_name 
    -------+---------------+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+---------------------+----------------+----------------+------------+-----------
    nbZY_ | Get rich fast | You should all invest in EmptyStack Solutions soon or you'll regret it. My dad works there and he's got some serious inside intel. Their self-driving taxis are the future and the future is here. | 2048-04-08 00:00:00 | smart-money-44 | smart-money-44 | Brad       | Steele

-- 3. Find all other accounts with the same last name.

    -- My query:
    select * from forum_accounts where last_name ILIKE 'Steele';

    -- Result:
        username     | first_name | last_name 
    -----------------+------------+-----------
    sharp-engine-57 | Andrew     | Steele
    stinky-tofu-98  | Kevin      | Steele
    smart-money-44  | Brad       | Steele
    (3 rows)    

-- 4. Find all accounts in emptystack_accounts with the same last name.
    -- My query:
    select * from emptystack_accounts WHERE last_name ILIKE 'Steele';

    -- Result:
        username    |  password   | first_name | last_name 
    ----------------+-------------+------------+-----------
    triple-cart-38 | password456 | Andrew     | Steele
    lance-main-11  | password789 | Lance      | Steele
    (2 rows)



 triple-cart-38 | password456 | Andrew     | Steele

-- 6. Find the message in emptystack_messages that mentions a project involving self-driving taxis. That message is sent from an admin account and also reveals the project code.

    -- My query:
        SELECT * FROM public.emptystack_messages WHERE body ILIKE '%taxi%' or subject ILIKE '%taxi%';
    
    -- Result:
        id   |     from     |       to       |   subject    |                            body                            
        -------+--------------+----------------+--------------+------------------------------------------------------------
        LidWj | your-boss-99 | triple-cart-38 | Project TAXI | Deploy Project TAXI by end of week. We need this out ASAP.
        (1 row)

-- 7. Get the credentials for the admin account from emptystack_accounts.
    
    -- My query:
        SELECT * FROM public.emptystack_accounts WHERE username IN ('your-boss-99');

    -- Result:
        username   |    password    | first_name | last_name 
        --------------+----------------+------------+-----------
        your-boss-99 | notagaincarter | Skylar     | Singer

-- 8. Get the ID of the project from emptystack_projects.
        
        -- My query:
            SELECT id, code
            FROM public.emptystack_projects
            WHERE code = 'TAXI';

        -- Result:
                id    | code 
            ----------+------
            DczE0v2b | TAXI
            (1 row)

-- 9. Done!