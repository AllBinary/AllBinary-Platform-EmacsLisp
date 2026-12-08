;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package admin.taghelpers

(defclass BasicGroupItemsRequestHelper (ModifyTable)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_request :initform nil)
   (f_id :initform nil)
   (f_itemOne :initform nil)
   (f_itemTwo :initform nil)
   (f_itemThree :initform nil)
   (f_itemFour :initform nil)
   (f_itemFive :initform nil)
   (f_itemSix :initform nil)
   (f_itemSeven :initform nil)
   (f_itemEight :initform nil)
   (f_itemNine :initform nil)
   (f_itemTen :initform nil)
   (f_timeEntered :initform nil)
   (f_lastModified :initform nil)))

    
(defun BasicGroupItemsRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'BasicGroupItemsRequestHelper)))
    (BasicGroupItemsRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun BasicGroupItemsRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "ModifyTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this BasicGroupItemsRequestHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)))
        (setf (JR.lexicalField this 'f_itemOne) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicGroupItemData.jstatic_ITEM_ONE)))
        (setf (JR.lexicalField this 'f_itemTwo) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicGroupItemData.jstatic_ITEM_TWO)))
        (setf (JR.lexicalField this 'f_itemThree) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicGroupItemData.jstatic_ITEM_THREE)))
        (setf (JR.lexicalField this 'f_itemFour) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicGroupItemData.jstatic_ITEM_FOUR)))
        (setf (JR.lexicalField this 'f_itemFive) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicGroupItemData.jstatic_ITEM_FIVE)))
        (setf (JR.lexicalField this 'f_itemSix) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicGroupItemData.jstatic_ITEM_SIX)))
        (setf (JR.lexicalField this 'f_itemSeven) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicGroupItemData.jstatic_ITEM_SEVEN)))
        (setf (JR.lexicalField this 'f_itemEight) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicGroupItemData.jstatic_ITEM_EIGHT)))
        (setf (JR.lexicalField this 'f_itemNine) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicGroupItemData.jstatic_ITEM_NINE)))
        (setf (JR.lexicalField this 'f_itemTen) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicGroupItemData.jstatic_ITEM_TEN)))
        (setf (JR.lexicalField this 'f_timeEntered) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)))
        (setf (JR.lexicalField this 'f_lastModified) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED))))))

    
(unless (fboundp 'jm_getHashMap_0) (cl-defgeneric jm_getHashMap_0 (this)))
(cl-defmethod jm_getHashMap_0 ((this BasicGroupItemsRequestHelper))
  (let (l_values l_calendar l_time)
    (cl-block jreturn
        (setf l_values (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_values (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) (JR.lexicalField this 'f_id))
        (jm_put_2 l_values (BasicGroupItemData.jstatic_ITEM_ONE) (JR.lexicalField this 'f_itemOne))
        (jm_put_2 l_values (BasicGroupItemData.jstatic_ITEM_TWO) (JR.lexicalField this 'f_itemTwo))
        (jm_put_2 l_values (BasicGroupItemData.jstatic_ITEM_THREE) (JR.lexicalField this 'f_itemThree))
        (jm_put_2 l_values (BasicGroupItemData.jstatic_ITEM_FOUR) (JR.lexicalField this 'f_itemFour))
        (jm_put_2 l_values (BasicGroupItemData.jstatic_ITEM_FIVE) (JR.lexicalField this 'f_itemFive))
        (jm_put_2 l_values (BasicGroupItemData.jstatic_ITEM_SIX) (JR.lexicalField this 'f_itemSix))
        (jm_put_2 l_values (BasicGroupItemData.jstatic_ITEM_SEVEN) (JR.lexicalField this 'f_itemSeven))
        (jm_put_2 l_values (BasicGroupItemData.jstatic_ITEM_EIGHT) (JR.lexicalField this 'f_itemEight))
        (jm_put_2 l_values (BasicGroupItemData.jstatic_ITEM_NINE) (JR.lexicalField this 'f_itemNine))
        (jm_put_2 l_values (BasicGroupItemData.jstatic_ITEM_TEN) (JR.lexicalField this 'f_itemTen))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_put_2 l_values (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_time)
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this BasicGroupItemsRequestHelper))
  (let (l_calendar l_time l_values l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
            (setf l_values (BasicArrayListD.jnew_0))
            (jm_add_1 l_values (JR.lexicalField this 'f_id))
            (jm_add_1 l_values (JR.lexicalField this 'f_itemOne))
            (jm_add_1 l_values (JR.lexicalField this 'f_itemTwo))
            (jm_add_1 l_values (JR.lexicalField this 'f_itemThree))
            (jm_add_1 l_values (JR.lexicalField this 'f_itemFour))
            (jm_add_1 l_values (JR.lexicalField this 'f_itemFive))
            (jm_add_1 l_values (JR.lexicalField this 'f_itemSix))
            (jm_add_1 l_values (JR.lexicalField this 'f_itemSeven))
            (jm_add_1 l_values (JR.lexicalField this 'f_itemEight))
            (jm_add_1 l_values (JR.lexicalField this 'f_itemNine))
            (jm_add_1 l_values (JR.lexicalField this 'f_itemTen))
            (jm_add_1 l_values l_time)
            (jm_add_1 l_values l_time)
            (jm_insert_1 (jm_getBasicGroupItemsEntityInstance_0 (BasicGroupItemsEntityFactory.jm_getInstance_0)) l_values)
            (setf l_success (JR.concat (JR.concat "Successfully inserted " (JR.lexicalField this 'f_id)) " into items table"))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "insert()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error (JR.concat (JR.concat "Failed to insert " (JR.lexicalField this 'f_id)) " into items table"))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "inserts()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this BasicGroupItemsRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_delete_1 (jm_getBasicGroupItemsEntityInstance_0 (BasicGroupItemsEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_id))
            (setf l_success "Successfully deleted")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "delete()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to delete")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this BasicGroupItemsRequestHelper))
  (let (l_success l_values l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Update Pricing Successful")
            (setf l_values (jm_getHashMap_0 this))
            (jm_update_1 (jm_getBasicGroupItemsEntityInstance_0 (BasicGroupItemsEntityFactory.jm_getInstance_0)) l_values)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_id)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) l_success)) this "update()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error (JR.concat "Failed to update: " (JR.lexicalField this 'f_id)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasicGroupItemsRequestHelper" "ModifyTable")


(JR.classPackage "BasicGroupItemsRequestHelper" "admin.taghelpers")

