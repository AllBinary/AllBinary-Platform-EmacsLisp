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

(defclass BasicOptionItemsRequestHelper (ModifyTable)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_request :initform nil)
   (f_id :initform nil)
   (f_optionOneTitle :initform nil)
   (f_defaultOptionItem :initform nil)
   (f_defaultOptionValue :initform nil)
   (f_optionItem :initform nil)
   (f_optionValue :initform nil)
   (f_timeEntered :initform nil)
   (f_lastModified :initform nil)))

    
(defun BasicOptionItemsRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'BasicOptionItemsRequestHelper)))
    (BasicOptionItemsRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun BasicOptionItemsRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "ModifyTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this BasicOptionItemsRequestHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_optionItem) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_optionValue) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_id) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)))
        (setf (JR.lexicalField this 'f_optionOneTitle) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_TITLE)))
        (setf (JR.lexicalField this 'f_defaultOptionItem) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_DEFAULT_OPTION_ITEM)))
        (setf (JR.lexicalField this 'f_defaultOptionValue) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_DEFAULT_OPTION_VALUE)))
        (jm_add_1 (JR.lexicalField this 'f_optionItem) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_ONE_ITEM)))
        (jm_add_1 (JR.lexicalField this 'f_optionValue) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_ONE_VALUE)))
        (jm_add_1 (JR.lexicalField this 'f_optionItem) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_TWO_ITEM)))
        (jm_add_1 (JR.lexicalField this 'f_optionValue) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_TWO_VALUE)))
        (jm_add_1 (JR.lexicalField this 'f_optionItem) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_THREE_ITEM)))
        (jm_add_1 (JR.lexicalField this 'f_optionValue) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_THREE_VALUE)))
        (jm_add_1 (JR.lexicalField this 'f_optionItem) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_FOUR_ITEM)))
        (jm_add_1 (JR.lexicalField this 'f_optionValue) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_FOUR_VALUE)))
        (jm_add_1 (JR.lexicalField this 'f_optionItem) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_FIVE_ITEM)))
        (jm_add_1 (JR.lexicalField this 'f_optionValue) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_FIVE_VALUE)))
        (jm_add_1 (JR.lexicalField this 'f_optionItem) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_SIX_ITEM)))
        (jm_add_1 (JR.lexicalField this 'f_optionValue) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_SIX_VALUE)))
        (jm_add_1 (JR.lexicalField this 'f_optionItem) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_ITEM)))
        (jm_add_1 (JR.lexicalField this 'f_optionValue) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_VALUE)))
        (jm_add_1 (JR.lexicalField this 'f_optionItem) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_ITEM)))
        (jm_add_1 (JR.lexicalField this 'f_optionValue) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_VALUE)))
        (jm_add_1 (JR.lexicalField this 'f_optionItem) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_NINE_ITEM)))
        (jm_add_1 (JR.lexicalField this 'f_optionValue) (jm_getParameter_1 (JR.lexicalField this 'f_request) (BasicOptionItemData.jstatic_OPTION_ONE_NINE_VALUE)))
        (setf (JR.lexicalField this 'f_timeEntered) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)))
        (setf (JR.lexicalField this 'f_lastModified) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED))))))

    
(unless (fboundp 'jm_getHashMap_0) (cl-defgeneric jm_getHashMap_0 (this)))
(cl-defmethod jm_getHashMap_0 ((this BasicOptionItemsRequestHelper))
  (let (l_values l_calendar l_time)
    (cl-block jreturn
        (setf l_values (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_values (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) (JR.lexicalField this 'f_id))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_ONE_ITEM) (jm_get_1 (JR.lexicalField this 'f_optionItem) 0))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_ONE_VALUE) (jm_get_1 (JR.lexicalField this 'f_optionValue) 0))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_TWO_ITEM) (jm_get_1 (JR.lexicalField this 'f_optionItem) 1))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_TWO_VALUE) (jm_get_1 (JR.lexicalField this 'f_optionValue) 1))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_THREE_ITEM) (jm_get_1 (JR.lexicalField this 'f_optionItem) 2))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_THREE_VALUE) (jm_get_1 (JR.lexicalField this 'f_optionValue) 2))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_FOUR_ITEM) (jm_get_1 (JR.lexicalField this 'f_optionItem) 3))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_FOUR_VALUE) (jm_get_1 (JR.lexicalField this 'f_optionValue) 3))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_FIVE_ITEM) (jm_get_1 (JR.lexicalField this 'f_optionItem) 4))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_FIVE_VALUE) (jm_get_1 (JR.lexicalField this 'f_optionValue) 4))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_SIX_ITEM) (jm_get_1 (JR.lexicalField this 'f_optionItem) 5))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_SIX_VALUE) (jm_get_1 (JR.lexicalField this 'f_optionValue) 5))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_ITEM) (jm_get_1 (JR.lexicalField this 'f_optionItem) 6))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_VALUE) (jm_get_1 (JR.lexicalField this 'f_optionValue) 6))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_ITEM) (jm_get_1 (JR.lexicalField this 'f_optionItem) 7))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_VALUE) (jm_get_1 (JR.lexicalField this 'f_optionValue) 7))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_NINE_ITEM) (jm_get_1 (JR.lexicalField this 'f_optionItem) 8))
        (jm_put_2 l_values (BasicOptionItemData.jstatic_OPTION_ONE_NINE_VALUE) (jm_get_1 (JR.lexicalField this 'f_optionValue) 8))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_put_2 l_values (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_time)
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this BasicOptionItemsRequestHelper))
  (let (l_calendar l_time l_values l_size l_index l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
            (setf l_values (BasicArrayListD.jnew_0))
            (jm_add_1 l_values (JR.lexicalField this 'f_id))
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_optionValue)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_add_1 l_values (jm_get_1 (JR.lexicalField this 'f_optionValue) l_index))
                (jm_add_1 l_values (jm_get_1 (JR.lexicalField this 'f_optionItem) l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_add_1 l_values l_time)
            (jm_add_1 l_values l_time)
            (jm_insert_1 (jm_getBasicOptionItemsEntityInstance_0 (BasicOptionItemsEntityFactory.jm_getInstance_0)) l_values)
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
(cl-defmethod jm_delete_0 ((this BasicOptionItemsRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_delete_1 (jm_getBasicOptionItemsEntityInstance_0 (BasicOptionItemsEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_id))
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
(cl-defmethod jm_update_0 ((this BasicOptionItemsRequestHelper))
  (let (l_success l_values l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Update Pricing Successful")
            (setf l_values (jm_getHashMap_0 this))
            (jm_update_1 (jm_getBasicOptionItemsEntityInstance_0 (BasicOptionItemsEntityFactory.jm_getInstance_0)) l_values)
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
(JR.inheritStatics "BasicOptionItemsRequestHelper" "ModifyTable")


(JR.classPackage "BasicOptionItemsRequestHelper" "admin.taghelpers")

