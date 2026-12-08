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

(defclass PermissionItemsRequestHelper (ModifyTable)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_request :initform nil)
   (f_id :initform nil)
   (f_enabled :initform nil)
   (f_number :initform nil)
   (f_who :initform nil)
   (f_what :initform nil)
   (f_type :initform nil)
   (f_remoteAddr :initform nil)
   (f_startTime :initform nil)
   (f_endTime :initform nil)
   (f_price :initform nil)
   (f_timeEntered :initform nil)
   (f_lastModified :initform nil)))

    
(defun PermissionItemsRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'PermissionItemsRequestHelper)))
    (PermissionItemsRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun PermissionItemsRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "ModifyTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this PermissionItemsRequestHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)))
        (setf (JR.lexicalField this 'f_number) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_NUMBER)))
        (setf (JR.lexicalField this 'f_enabled) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE)))
        (setf (JR.lexicalField this 'f_who) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PermissionItemData.jstatic_WHO)))
        (setf (JR.lexicalField this 'f_what) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PermissionItemData.jstatic_WHAT)))
        (setf (JR.lexicalField this 'f_type) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PermissionItemData.jstatic_TYPE)))
        (setf (JR.lexicalField this 'f_remoteAddr) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PermissionItemData.jstatic_REMOTE_ADDR)))
        (setf (JR.lexicalField this 'f_startTime) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PermissionItemData.jstatic_START_TIME)))
        (setf (JR.lexicalField this 'f_endTime) (jm_getParameter_1 (JR.lexicalField this 'f_request) (PermissionItemData.jstatic_END_TIME)))
        (setf (JR.lexicalField this 'f_price) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRICE)))
        (setf (JR.lexicalField this 'f_timeEntered) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)))
        (setf (JR.lexicalField this 'f_lastModified) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED))))))

    
(unless (fboundp 'jm_getHashMap_0) (cl-defgeneric jm_getHashMap_0 (this)))
(cl-defmethod jm_getHashMap_0 ((this PermissionItemsRequestHelper))
  (let (l_values l_calendar l_time)
    (cl-block jreturn
        (setf l_values (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_values (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) (JR.lexicalField this 'f_id))
        (jm_put_2 l_values (slot-value (JR.lexicalField this 'f_basicItemData) 'f_NUMBER) (JR.lexicalField this 'f_number))
        (jm_put_2 l_values (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE) (JR.lexicalField this 'f_enabled))
        (jm_put_2 l_values (PermissionItemData.jstatic_WHO) (JR.lexicalField this 'f_who))
        (jm_put_2 l_values (PermissionItemData.jstatic_WHAT) (JR.lexicalField this 'f_what))
        (jm_put_2 l_values (PermissionItemData.jstatic_TYPE) (JR.lexicalField this 'f_type))
        (jm_put_2 l_values (PermissionItemData.jstatic_REMOTE_ADDR) (JR.lexicalField this 'f_remoteAddr))
        (jm_put_2 l_values (PermissionItemData.jstatic_START_TIME) (JR.lexicalField this 'f_startTime))
        (jm_put_2 l_values (PermissionItemData.jstatic_END_TIME) (JR.lexicalField this 'f_endTime))
        (jm_put_2 l_values (slot-value (JR.lexicalField this 'f_basicItemData) 'f_PRICE) (JR.lexicalField this 'f_price))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_put_2 l_values (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_time)
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this PermissionItemsRequestHelper))
  (let (l_calendar l_time l_values l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
            (setf l_values (BasicArrayListD.jnew_0))
            (jm_add_1 l_values (JR.lexicalField this 'f_id))
            (jm_add_1 l_values (JR.lexicalField this 'f_number))
            (jm_add_1 l_values (JR.lexicalField this 'f_enabled))
            (jm_add_1 l_values (JR.lexicalField this 'f_who))
            (jm_add_1 l_values (JR.lexicalField this 'f_what))
            (jm_add_1 l_values (JR.lexicalField this 'f_type))
            (jm_add_1 l_values (JR.lexicalField this 'f_remoteAddr))
            (jm_add_1 l_values (JR.lexicalField this 'f_startTime))
            (jm_add_1 l_values (JR.lexicalField this 'f_endTime))
            (jm_add_1 l_values (JR.lexicalField this 'f_price))
            (jm_add_1 l_values l_time)
            (jm_add_1 l_values l_time)
            (jm_insert_1 (jm_getPermissionItemsEntityInstance_0 (PermissionItemsEntityFactory.jm_getInstance_0)) l_values)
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
(cl-defmethod jm_delete_0 ((this PermissionItemsRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_delete_1 (jm_getPermissionItemsEntityInstance_0 (PermissionItemsEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_id))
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
(cl-defmethod jm_update_0 ((this PermissionItemsRequestHelper))
  (let (l_success l_values l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Update Pricing Successful")
            (setf l_values (jm_getHashMap_0 this))
            (jm_update_1 (jm_getPermissionItemsEntityInstance_0 (PermissionItemsEntityFactory.jm_getInstance_0)) l_values)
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
(JR.inheritStatics "PermissionItemsRequestHelper" "ModifyTable")


(JR.classPackage "PermissionItemsRequestHelper" "admin.taghelpers")

