#!/usr/bin/env fish

set DATA_DIR "data"
set DATA_FILE "$DATA_DIR/tasks.txt"
set REPORT_DIR "reports"

mkdir -p $DATA_DIR
mkdir -p $REPORT_DIR
touch $DATA_FILE

function add_task
    read -P "Введите новую задачу: " task
    if test -n "$task"
        echo $task >> $DATA_FILE
        echo "Задача добавлена"
    else
        echo "Задача не может быть пустой"
    end
end

function view_tasks
    echo "----- Список задач -----"
    if test -s $DATA_FILE
        sort $DATA_FILE
    else
        echo "Список задач пуст"
    end
end

function search_tasks
    read -P "Введите слово для поиска: " query
    echo "--- Результаты поиска ---"
    if grep -i "$query" $DATA_FILE
    else
        echo "Ничего не найдено по запросу '$query'"
    end
end

function generate_report
    set count (wc -l < $DATA_FILE)
    set report_file "$REPORT_DIR/report_"(date +%Y%m%d_%H%M%S)".txt"
    echo "Всего задач в списке: $count" > $report_file
    echo "Отчет создан и сохранен в $report_file"
    cat $report_file
end

while true
    echo ""
    echo "=========================="
    echo "      МЕНЕДЖЕР ЗАДАЧ      "
    echo "=========================="
    echo "1. Добавить задачу"
    echo "2. Посмотреть все задачи"
    echo "3. Найти задачу"
    echo "4. Создать отчет (кол-во задач)"
    echo "5. Выход"
    echo "=========================="
    read -P "Выберите пункт меню: " choice

    switch $choice
        case 1
            add_task
        case 2
            view_tasks
        case 3
            search_tasks
        case 4
            generate_report
        case 5
            echo "See u"
            break
        case '*'
            echo "Нет такого пункта"
    end
end
