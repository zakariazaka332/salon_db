#! /bin/bash
PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"

echo -e "\n~~~~Salon Appointment Scheduler~~~~\n"
echo -e "Welcome to My Salon, how can I help you?\n" 
MAIN_MENU(){
  if [[ $1 ]]
  then echo -e "\n$1" 
  fi
echo -e "1) Cutting & Styling\n2) Coloring\n3) Nail Art\n4) Facials"
read SERVICE_ID_SELECTED
case $SERVICE_ID_SELECTED in
1)SERVICE_ID_SELECTED=1;;
2)SERVICE_ID_SELECTED=2;;
3)SERVICE_ID_SELECTED=3;;
4)SERVICE_ID_SELECTED=4;;
*)MAIN_MENU "I could not find that service. What would you like today?";;
esac
}

INSERT_MENU(){
#if [[ $1 ]]
 # then SERVICE_NAME=$($PSQL "select name from services where service_id=$1 ")
  #fi
  SERVICE_NAME=$($PSQL "select name from services where service_id=$SERVICE_ID_SELECTED")
echo -e "\nWhat's your phone number?"
read CUSTOMER_PHONE
#get the customer id if he's already a customer
CUSTOMER_ID=$($PSQL "select customer_id from customers where phone='$CUSTOMER_PHONE'")
 if [[ -z $CUSTOMER_ID ]]
  then 
  echo -e "\nI don't have a record for that phone number, what's your name?"
  read CUSTOMER_NAME
  #inserting new custoomers
  insert_new_custo=$($PSQL "insert into customers(phone,name) values('$CUSTOMER_PHONE','$CUSTOMER_NAME')")
  fi
  CUSTOMER_NAME=$($PSQL "select name from customers where phone='$CUSTOMER_PHONE'")
  echo -e "\nWhat time would you like your $SERVICE_NAME, $CUSTOMER_NAME?"
  read SERVICE_TIME
  CUSTOMER_ID=$($PSQL "select customer_id from customers where phone='$CUSTOMER_PHONE'")
 #inserting appoinment
 insert_new_app=$($PSQL "insert into appointments(customer_id,service_id,time) values($CUSTOMER_ID,$SERVICE_ID_SELECTED,'$SERVICE_TIME')")
S_NAME_TRIMMED=$(echo $SERVICE_NAME | sed -r 's/^ *| *$//g')
  C_NAME_TRIMMED=$(echo $CUSTOMER_NAME | sed -r 's/^ *| *$//g')
 echo -e "\nI have put you down for a $S_NAME_TRIMMED at $SERVICE_TIME, $C_NAME_TRIMMED."
}
MAIN_MENU
INSERT_MENU 