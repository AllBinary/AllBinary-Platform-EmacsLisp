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
;;;; package org.allbinary.business.user.quoterequest

(defclass QuoteRequest (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_id :initform nil)
   (f_userName :initform nil)
   (f_projectInfo :initform nil)
   (f_userComments :initform nil)
   (f_budget :initform nil)
   (f_timeFrame :initform nil)
   (f_comments :initform nil)))

    
(defun QuoteRequest.jnew_2 (l_userName l_request)
  (let ((this (make-instance 'QuoteRequest)))
    (QuoteRequest.jinit_2 this l_userName l_request)
    this))

(defun QuoteRequest.jinit_2 (this l_userName l_request)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
  (let (l_quoteRequestData)
    (cl-block jreturn
        (setf l_quoteRequestData (QuoteRequestData.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_id) (jm_getNext_0 (QuoteRequestIdGenerator.jnew_0)))
        (jm_setUserName_1 this l_userName)
        (jm_setProjectInfo_1 this (jm_getParameter_1 l_request (slot-value l_quoteRequestData 'f_PROJECT_INFO)))
        (jm_setUserComments_1 this (jm_getParameter_1 l_request (slot-value l_quoteRequestData 'f_CUSTOMER_COMMENTS)))
        (jm_setBudget_1 this (jm_getParameter_1 l_request (slot-value l_quoteRequestData 'f_BUDGET)))
        (jm_setTimeFrame_1 this (jm_getParameter_1 l_request (slot-value l_quoteRequestData 'f_TIMEFRAME)))
        (jm_setComments_1 this (jm_getParameter_1 l_request (slot-value l_quoteRequestData 'f_COMMENTS)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Created with: " (JR.str (jm_toHashMap_0 this))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(defun QuoteRequest.jnew_1 (l_hashMap)
  (let ((this (make-instance 'QuoteRequest)))
    (QuoteRequest.jinit_1 this l_hashMap)
    this))

(defun QuoteRequest.jinit_1 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
  (let (l_quoteRequestData)
    (cl-block jreturn
        (setf l_quoteRequestData (QuoteRequestData.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_id) (jm_get_1 l_hashMap (slot-value l_quoteRequestData 'f_ID)))
        (jm_setUserName_1 this (jm_get_1 l_hashMap (UserData.jstatic_USERNAME)))
        (jm_setProjectInfo_1 this (jm_get_1 l_hashMap (slot-value l_quoteRequestData 'f_PROJECT_INFO)))
        (jm_setUserComments_1 this (jm_get_1 l_hashMap (slot-value l_quoteRequestData 'f_CUSTOMER_COMMENTS)))
        (jm_setBudget_1 this (jm_get_1 l_hashMap (slot-value l_quoteRequestData 'f_BUDGET)))
        (jm_setTimeFrame_1 this (jm_get_1 l_hashMap (slot-value l_quoteRequestData 'f_TIMEFRAME)))
        (jm_setComments_1 this (jm_get_1 l_hashMap (slot-value l_quoteRequestData 'f_COMMENTS)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Created with: " (JR.str (jm_toHashMap_0 this))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this QuoteRequest))
  (let (l_valid)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valid t)
            (if (or (or (null (JR.lexicalField this 'f_userName)) (< (length (JR.lexicalField this 'f_userName)) 4)) (> (length (JR.lexicalField this 'f_userName)) 250))
                (progn
                (setf l_valid nil)))
            (if (or (or (null (JR.lexicalField this 'f_projectInfo)) (< (length (JR.lexicalField this 'f_projectInfo)) 0)) (> (length (JR.lexicalField this 'f_projectInfo)) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (setf l_valid nil)))
            (if (or (or (null (JR.lexicalField this 'f_userComments)) (< (length (JR.lexicalField this 'f_userComments)) 0)) (> (length (JR.lexicalField this 'f_userComments)) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (setf l_valid nil)))
            (if (or (or (null (JR.lexicalField this 'f_budget)) (< (length (JR.lexicalField this 'f_budget)) 0)) (> (length (JR.lexicalField this 'f_budget)) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (setf l_valid nil)))
            (if (or (or (null (JR.lexicalField this 'f_timeFrame)) (< (length (JR.lexicalField this 'f_timeFrame)) 0)) (> (length (JR.lexicalField this 'f_timeFrame)) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (setf l_valid nil)))
            (if (or (or (null (JR.lexicalField this 'f_comments)) (< (length (JR.lexicalField this 'f_comments)) 0)) (> (length (JR.lexicalField this 'f_comments)) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (setf l_valid nil)))
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this QuoteRequest))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (or (or (null (JR.lexicalField this 'f_userName)) (< (length (JR.lexicalField this 'f_userName)) 4)) (> (length (JR.lexicalField this 'f_userName)) 250))
                (progn
                (jm_append_1 l_stringBuffer "Please enter a User Name with more than 4 characters.<br>")))
            (if (or (or (null (JR.lexicalField this 'f_projectInfo)) (< (length (JR.lexicalField this 'f_projectInfo)) 0)) (> (length (JR.lexicalField this 'f_projectInfo)) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Please enter Project Info with less than " (JR.str (AbSqlData.jstatic_MAXBLOB))) " characters.<br>"))))
            (if (or (or (null (JR.lexicalField this 'f_userComments)) (< (length (JR.lexicalField this 'f_userComments)) 0)) (> (length (JR.lexicalField this 'f_userComments)) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Please enter User Comments with less than " (JR.str (AbSqlData.jstatic_MAXBLOB))) " characters.<br>"))))
            (if (or (or (null (JR.lexicalField this 'f_budget)) (< (length (JR.lexicalField this 'f_budget)) 0)) (> (length (JR.lexicalField this 'f_budget)) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Please enter Budget with less than " (JR.str (AbSqlData.jstatic_MAXBLOB))) " characters.<br>"))))
            (if (or (or (null (JR.lexicalField this 'f_timeFrame)) (< (length (JR.lexicalField this 'f_timeFrame)) 0)) (> (length (JR.lexicalField this 'f_timeFrame)) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Please enter time frame with less than " (JR.str (AbSqlData.jstatic_MAXBLOB))) " characters.<br>"))))
            (if (or (or (null (JR.lexicalField this 'f_comments)) (< (length (JR.lexicalField this 'f_comments)) 0)) (> (length (JR.lexicalField this 'f_comments)) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Please enter comments with less than " (JR.str (AbSqlData.jstatic_MAXBLOB))) " characters.<br>"))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this QuoteRequest))
  (let (l_values l_calendar l_time)
    (cl-block jreturn
        (setf l_values (BasicArrayListD.jnew_0))
        (jm_add_1 l_values (JR.lexicalField this 'f_id))
        (jm_add_1 l_values (JR.lexicalField this 'f_userName))
        (jm_add_1 l_values (JR.lexicalField this 'f_projectInfo))
        (jm_add_1 l_values (JR.lexicalField this 'f_userComments))
        (jm_add_1 l_values (JR.lexicalField this 'f_budget))
        (jm_add_1 l_values (JR.lexicalField this 'f_timeFrame))
        (jm_add_1 l_values (JR.lexicalField this 'f_comments))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_add_1 l_values l_time)
        (jm_add_1 l_values l_time)
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this QuoteRequest))
  (let (l_quoteRequestData l_values l_calendar l_time)
    (cl-block jreturn
        (setf l_quoteRequestData (QuoteRequestData.jm_getInstance_0))
        (setf l_values (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_values (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))
        (jm_put_2 l_values (slot-value l_quoteRequestData 'f_PROJECT_INFO) (JR.lexicalField this 'f_projectInfo))
        (jm_put_2 l_values (slot-value l_quoteRequestData 'f_CUSTOMER_COMMENTS) (JR.lexicalField this 'f_userComments))
        (jm_put_2 l_values (slot-value l_quoteRequestData 'f_BUDGET) (JR.lexicalField this 'f_budget))
        (jm_put_2 l_values (slot-value l_quoteRequestData 'f_TIMEFRAME) (JR.lexicalField this 'f_timeFrame))
        (jm_put_2 l_values (slot-value l_quoteRequestData 'f_COMMENTS) (JR.lexicalField this 'f_comments))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_put_2 l_values (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_time)
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this QuoteRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userName) l_value))))

    
(unless (fboundp 'jm_setProjectInfo_1) (cl-defgeneric jm_setProjectInfo_1 (this p1)))
(cl-defmethod jm_setProjectInfo_1 ((this QuoteRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_projectInfo) l_value))))

    
(unless (fboundp 'jm_setUserComments_1) (cl-defgeneric jm_setUserComments_1 (this p1)))
(cl-defmethod jm_setUserComments_1 ((this QuoteRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userComments) l_value))))

    
(unless (fboundp 'jm_setBudget_1) (cl-defgeneric jm_setBudget_1 (this p1)))
(cl-defmethod jm_setBudget_1 ((this QuoteRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_budget) l_value))))

    
(unless (fboundp 'jm_setTimeFrame_1) (cl-defgeneric jm_setTimeFrame_1 (this p1)))
(cl-defmethod jm_setTimeFrame_1 ((this QuoteRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeFrame) l_value))))

    
(unless (fboundp 'jm_setComments_1) (cl-defgeneric jm_setComments_1 (this p1)))
(cl-defmethod jm_setComments_1 ((this QuoteRequest) l_value)
  (let (l_stringUtil)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_comments) l_value)
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (if (null (JR.lexicalField this 'f_comments))
            (progn
            (setf (JR.lexicalField this 'f_comments) (slot-value l_stringUtil 'f_EMPTY_STRING)))))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this QuoteRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userName)))))

    
(unless (fboundp 'jm_getProjectInfo_0) (cl-defgeneric jm_getProjectInfo_0 (this)))
(cl-defmethod jm_getProjectInfo_0 ((this QuoteRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_projectInfo)))))

    
(unless (fboundp 'jm_getUserComments_0) (cl-defgeneric jm_getUserComments_0 (this)))
(cl-defmethod jm_getUserComments_0 ((this QuoteRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userComments)))))

    
(unless (fboundp 'jm_getBudget_0) (cl-defgeneric jm_getBudget_0 (this)))
(cl-defmethod jm_getBudget_0 ((this QuoteRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_budget)))))

    
(unless (fboundp 'jm_getTimeFrame_0) (cl-defgeneric jm_getTimeFrame_0 (this)))
(cl-defmethod jm_getTimeFrame_0 ((this QuoteRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeFrame)))))

    
(unless (fboundp 'jm_getComments_0) (cl-defgeneric jm_getComments_0 (this)))
(cl-defmethod jm_getComments_0 ((this QuoteRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_comments)))))


(JR.classPackage "QuoteRequest" "org.allbinary.business.user.quoterequest")

