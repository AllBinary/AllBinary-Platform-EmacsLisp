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
;;;; package org.allbinary.business.installer

(defclass Initializer (JObject)
  ((f_logUtil :initform nil)
   (f_userJdbcDriver :initform nil)
   (f_userName :initform nil)
   (f_userUserName :initform nil)
   (f_userPassword :initform nil)
   (f_userSchema :initform nil)
   (f_userServer :initform nil)
   (f_userPort :initform nil)
   (f_historyJdbcDriver :initform nil)
   (f_historyName :initform nil)
   (f_historyUserName :initform nil)
   (f_historyPassword :initform nil)
   (f_historySchema :initform nil)
   (f_historyServer :initform nil)
   (f_historyPort :initform nil)
   (f_logJdbcDriver :initform nil)
   (f_logName :initform nil)
   (f_logUserName :initform nil)
   (f_logPassword :initform nil)
   (f_logSchema :initform nil)
   (f_logServer :initform nil)
   (f_logPort :initform nil)
   (f_inventoryJdbcDriver :initform nil)
   (f_inventoryName :initform nil)
   (f_inventoryUserName :initform nil)
   (f_inventoryPassword :initform nil)
   (f_inventorySchema :initform nil)
   (f_inventoryServer :initform nil)
   (f_inventoryPort :initform nil)
   (f_staticPagesJdbcDriver :initform nil)
   (f_staticPagesName :initform nil)
   (f_staticPagesUserName :initform nil)
   (f_staticPagesPassword :initform nil)
   (f_staticPagesSchema :initform nil)
   (f_staticPagesServer :initform nil)
   (f_staticPagesPort :initform nil)))

(defvar Initializer.jcell_MAXDB :jnone)
(defun Initializer.jstatic_MAXDB ()
  (when (eq Initializer.jcell_MAXDB :jnone) (setq Initializer.jcell_MAXDB 0) (setq Initializer.jcell_MAXDB 30))
  Initializer.jcell_MAXDB)
(defun Initializer.jset_MAXDB (value) (setq Initializer.jcell_MAXDB value))
(gv-define-simple-setter Initializer.jstatic_MAXDB Initializer.jset_MAXDB)

(defvar Initializer.jcell_MAX :jnone)
(defun Initializer.jstatic_MAX ()
  (when (eq Initializer.jcell_MAX :jnone) (setq Initializer.jcell_MAX 0) (setq Initializer.jcell_MAX 16))
  Initializer.jcell_MAX)
(defun Initializer.jset_MAX (value) (setq Initializer.jcell_MAX value))
(gv-define-simple-setter Initializer.jstatic_MAX Initializer.jset_MAX)

(defvar Initializer.jcell_MIN :jnone)
(defun Initializer.jstatic_MIN ()
  (when (eq Initializer.jcell_MIN :jnone) (setq Initializer.jcell_MIN 0) (setq Initializer.jcell_MIN 4))
  Initializer.jcell_MIN)
(defun Initializer.jset_MIN (value) (setq Initializer.jcell_MIN value))
(gv-define-simple-setter Initializer.jstatic_MIN Initializer.jset_MIN)

(defvar Initializer.jcell_MINPASSWORD :jnone)
(defun Initializer.jstatic_MINPASSWORD ()
  (when (eq Initializer.jcell_MINPASSWORD :jnone) (setq Initializer.jcell_MINPASSWORD 0) (setq Initializer.jcell_MINPASSWORD 0))
  Initializer.jcell_MINPASSWORD)
(defun Initializer.jset_MINPASSWORD (value) (setq Initializer.jcell_MINPASSWORD value))
(gv-define-simple-setter Initializer.jstatic_MINPASSWORD Initializer.jset_MINPASSWORD)

    
(defun Initializer.jnew_1 (l_map)
  (let ((this (make-instance 'Initializer)))
    (Initializer.jinit_1 this l_map)
    this))

(defun Initializer.jinit_1 (this l_map)
  (JR.overload (list
    (list (function Initializer.jinit_1__1) (list "?" "L:Map"))
    (list (function Initializer.jinit_1__2) (list "?" "L:HashMap"))) this l_map))

(defun Initializer.jinit_1__1 (this l_map)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_stringBuffer l_hashMap l_keys l_keyArray l_size l_key l_values l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_keys (jm_keySet_0 l_map))
        (setf l_keyArray (jm_toArray_0 l_keys))
        (setf l_size (length l_keyArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_key (aref l_keyArray l_index))
            (setf l_values (jm_get_1 l_map l_key))
            (jm_put_2 l_hashMap (JR.newString l_key) (JR.newString (aref l_values 0)))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer "key: ")
            (jm_append_1 l_stringBuffer l_key)
            (jm_append_1 l_stringBuffer " Value: ")
            (jm_append_1 l_stringBuffer (aref l_values 0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "getFormData()"))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_getFormData_1 this l_hashMap)))
  this)

    
(defun Initializer.jinit_1__2 (this l_initHashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_getFormData_1 this l_initHashMap)))
  this)

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this Initializer) l_hashMap)
  (let (l_initializerData)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_initializerData (InitializerData.jm_getInstance_0))
            (setf (JR.lexicalField this 'f_userJdbcDriver) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_CUSTOMERJDBCDRIVER)))
            (setf (JR.lexicalField this 'f_userName) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_CUSTOMERNAME)))
            (setf (JR.lexicalField this 'f_userUserName) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_CUSTOMERUSERNAME)))
            (setf (JR.lexicalField this 'f_userPassword) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_CUSTOMERPASSWORD)))
            (setf (JR.lexicalField this 'f_userSchema) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_CUSTOMERSCHEMA)))
            (setf (JR.lexicalField this 'f_userServer) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_CUSTOMERSERVER)))
            (setf (JR.lexicalField this 'f_userPort) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_CUSTOMERPORT)))
            (setf (JR.lexicalField this 'f_historyJdbcDriver) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_HISTORYJDBCDRIVER)))
            (setf (JR.lexicalField this 'f_historyName) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_HISTORYNAME)))
            (setf (JR.lexicalField this 'f_historyUserName) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_HISTORYUSERNAME)))
            (setf (JR.lexicalField this 'f_historyPassword) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_HISTORYPASSWORD)))
            (setf (JR.lexicalField this 'f_historySchema) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_HISTORYSCHEMA)))
            (setf (JR.lexicalField this 'f_historyServer) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_HISTORYSERVER)))
            (setf (JR.lexicalField this 'f_historyPort) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_HISTORYPORT)))
            (setf (JR.lexicalField this 'f_logJdbcDriver) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_LOGJDBCDRIVER)))
            (setf (JR.lexicalField this 'f_logName) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_LOGNAME)))
            (setf (JR.lexicalField this 'f_logUserName) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_LOGUSERNAME)))
            (setf (JR.lexicalField this 'f_logPassword) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_LOGPASSWORD)))
            (setf (JR.lexicalField this 'f_logSchema) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_LOGSCHEMA)))
            (setf (JR.lexicalField this 'f_logServer) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_LOGSERVER)))
            (setf (JR.lexicalField this 'f_logPort) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_LOGPORT)))
            (setf (JR.lexicalField this 'f_inventoryJdbcDriver) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_INVENTORYJDBCDRIVER)))
            (setf (JR.lexicalField this 'f_inventoryName) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_INVENTORYNAME)))
            (setf (JR.lexicalField this 'f_inventoryUserName) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_INVENTORYUSERNAME)))
            (setf (JR.lexicalField this 'f_inventoryPassword) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_INVENTORYPASSWORD)))
            (setf (JR.lexicalField this 'f_inventorySchema) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_INVENTORYSCHEMA)))
            (setf (JR.lexicalField this 'f_inventoryServer) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_INVENTORYSERVER)))
            (setf (JR.lexicalField this 'f_inventoryPort) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_INVENTORYPORT)))
            (setf (JR.lexicalField this 'f_staticPagesJdbcDriver) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_STATICPAGESJDBCDRIVER)))
            (setf (JR.lexicalField this 'f_staticPagesName) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_STATICPAGESNAME)))
            (setf (JR.lexicalField this 'f_staticPagesUserName) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_STATICPAGESUSERNAME)))
            (setf (JR.lexicalField this 'f_staticPagesPassword) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_STATICPAGESPASSWORD)))
            (setf (JR.lexicalField this 'f_staticPagesSchema) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_STATICPAGESSCHEMA)))
            (setf (JR.lexicalField this 'f_staticPagesServer) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_STATICPAGESSERVER)))
            (setf (JR.lexicalField this 'f_staticPagesPort) (jm_get_1 l_hashMap (slot-value l_initializerData 'f_STATICPAGESPORT)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Unable to get form data" this "getFormData()" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isJdbcDriverValid_1) (cl-defgeneric jm_isJdbcDriverValid_1 (this p1)))
(cl-defmethod jm_isJdbcDriverValid_1 ((this Initializer) l_jdbcDriverClassPathString)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_newInstance_0 (Class.jm_forName_1 l_jdbcDriverClassPathString))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this Initializer))
  (let (l_isValid l_stringValidationUtil)
    (cl-block jreturn
        (setf l_isValid t)
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_userJdbcDriver)))
            (progn
            (setf l_isValid nil)))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_userName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_userUserName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_userPassword) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_historyJdbcDriver)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_historyName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_historyUserName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_historyPassword) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_logJdbcDriver)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_logName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_logUserName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_logPassword) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_inventoryJdbcDriver)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_inventoryName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_inventoryUserName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_inventoryPassword) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_staticPagesJdbcDriver)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_staticPagesName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_staticPagesUserName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_staticPagesPassword) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (progn
            (setf l_isValid nil)))
        (cl-return-from jreturn l_isValid))))

    
(unless (fboundp 'jm_getJdbcDriverValidationInfo_1) (cl-defgeneric jm_getJdbcDriverValidationInfo_1 (this p1)))
(cl-defmethod jm_getJdbcDriverValidationInfo_1 ((this Initializer) l_jdbcDriver)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "The JDBC driver (")
        (jm_append_1 l_stringBuffer l_jdbcDriver)
        (jm_append_1 l_stringBuffer ") you have provided is not valid.<br/>")
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getJdbcDriverSolutionInfo_0) (cl-defgeneric jm_getJdbcDriverSolutionInfo_0 (this)))
(cl-defmethod jm_getJdbcDriverSolutionInfo_0 ((this Initializer))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
        (jm_append_1 l_stringBuffer "1. A JDBC driver you specified is not in your classpath.<br/>")
        (jm_append_1 l_stringBuffer "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
        (jm_append_1 l_stringBuffer "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
        (jm_append_1 l_stringBuffer "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
        (jm_append_1 l_stringBuffer "2. The JDBC driver you specified does not exit.<br/>")
        (jm_append_1 l_stringBuffer "Solution: Get a JDBC driver. <br/>")
        (jm_append_1 l_stringBuffer "3. The JDBC driver you specified is not valid.<br/>")
        (jm_append_1 l_stringBuffer "Solution: Use a valid JDBC driver.<p/>")
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getInvalidInfo_0) (cl-defgeneric jm_getInvalidInfo_0 (this)))
(cl-defmethod jm_getInvalidInfo_0 ((this Initializer))
  (let (l_isJdbcDriversValid l_stringBuffer l_stringValidationUtil)
    (cl-block jreturn
        (setf l_isJdbcDriversValid t)
        (setf l_stringBuffer (StringMaker.jnew_0))
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_userJdbcDriver)))
            (progn
            (setf l_isJdbcDriversValid nil)
            (jm_append_1 l_stringBuffer (jm_getJdbcDriverValidationInfo_1 this (JR.lexicalField this 'f_userJdbcDriver)))))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_userName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "User db name should be < " (JR.str (Initializer.jstatic_MAXDB))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_userUserName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "User db username should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_userPassword) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "User DB password should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_historyJdbcDriver)))
            (progn
            (setf l_isJdbcDriversValid nil)
            (jm_append_1 l_stringBuffer (jm_getJdbcDriverValidationInfo_1 this (JR.lexicalField this 'f_historyJdbcDriver)))))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_historyName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "History db should be < " (JR.str (Initializer.jstatic_MAXDB))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_historyUserName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "History db username should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_historyPassword) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "History db password should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_logJdbcDriver)))
            (progn
            (setf l_isJdbcDriversValid nil)
            (jm_append_1 l_stringBuffer (jm_getJdbcDriverValidationInfo_1 this (JR.lexicalField this 'f_logJdbcDriver)))))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_logName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Log db should be < " (JR.str (Initializer.jstatic_MAXDB))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_logUserName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Log db username should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_logPassword) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Log db password should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_inventoryJdbcDriver)))
            (progn
            (setf l_isJdbcDriversValid nil)
            (jm_append_1 l_stringBuffer (jm_getJdbcDriverValidationInfo_1 this (JR.lexicalField this 'f_inventoryJdbcDriver)))))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_inventoryName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Inventory db should be < " (JR.str (Initializer.jstatic_MAXDB))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_inventoryUserName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Inventory db username should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_inventoryPassword) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Inventory DB password should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (if (not (jm_isJdbcDriverValid_1 this (JR.lexicalField this 'f_staticPagesJdbcDriver)))
            (progn
            (setf l_isJdbcDriversValid nil)
            (jm_append_1 l_stringBuffer (jm_getJdbcDriverValidationInfo_1 this (JR.lexicalField this 'f_staticPagesJdbcDriver)))))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_staticPagesName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAXDB)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Static Pages db should be < " (JR.str (Initializer.jstatic_MAXDB))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_staticPagesUserName) (Initializer.jstatic_MIN) (Initializer.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Static Pages db username should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MIN))) " characters in length.<br />"))))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_staticPagesPassword) (Initializer.jstatic_MINPASSWORD) (Initializer.jstatic_MAX)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat (JR.concat (JR.concat "Static Pages DB password should be < " (JR.str (Initializer.jstatic_MAX))) " and > ") (JR.str (Initializer.jstatic_MINPASSWORD))) " characters in length.<br />"))))
        (if (not l_isJdbcDriversValid)
            (progn
            (jm_append_1 l_stringBuffer (jm_getJdbcDriverSolutionInfo_0 this))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this Initializer))
  (let (l_userDbInitInfo l_historyDbInitInfo l_logDbInitInfo l_staticPagesDbInitInfo l_inventoryDbInitInfo)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Creating DB connection files" this "set()")
        (setf l_userDbInitInfo (UserDbInitInfo.jnew_1 nil))
        (jm_setJdbcDriver_1 l_userDbInitInfo (JR.lexicalField this 'f_userJdbcDriver))
        (jm_setName_1 l_userDbInitInfo (JR.lexicalField this 'f_userName))
        (jm_setUserName_1 l_userDbInitInfo (JR.lexicalField this 'f_userUserName))
        (jm_setPassword_1 l_userDbInitInfo (JR.lexicalField this 'f_userPassword))
        (jm_setSchema_1 l_userDbInitInfo (JR.lexicalField this 'f_userSchema))
        (jm_setServer_1 l_userDbInitInfo (JR.lexicalField this 'f_userServer))
        (jm_setPort_1 l_userDbInitInfo (JR.lexicalField this 'f_userPort))
        (jm_setHasRead_1 l_userDbInitInfo t)
        (jm_write_0 l_userDbInitInfo)
        (setf l_historyDbInitInfo (HistoryDbInitInfo.jnew_1 nil))
        (jm_setJdbcDriver_1 l_historyDbInitInfo (JR.lexicalField this 'f_historyJdbcDriver))
        (jm_setName_1 l_historyDbInitInfo (JR.lexicalField this 'f_historyName))
        (jm_setUserName_1 l_historyDbInitInfo (JR.lexicalField this 'f_historyUserName))
        (jm_setPassword_1 l_historyDbInitInfo (JR.lexicalField this 'f_historyPassword))
        (jm_setSchema_1 l_historyDbInitInfo (JR.lexicalField this 'f_historySchema))
        (jm_setServer_1 l_historyDbInitInfo (JR.lexicalField this 'f_historyServer))
        (jm_setPort_1 l_historyDbInitInfo (JR.lexicalField this 'f_historyPort))
        (jm_setHasRead_1 l_historyDbInitInfo t)
        (jm_write_0 l_historyDbInitInfo)
        (setf l_logDbInitInfo (LogDbInitInfo.jnew_1 nil))
        (jm_setJdbcDriver_1 l_logDbInitInfo (JR.lexicalField this 'f_logJdbcDriver))
        (jm_setName_1 l_logDbInitInfo (JR.lexicalField this 'f_logName))
        (jm_setUserName_1 l_logDbInitInfo (JR.lexicalField this 'f_logUserName))
        (jm_setPassword_1 l_logDbInitInfo (JR.lexicalField this 'f_logPassword))
        (jm_setSchema_1 l_logDbInitInfo (JR.lexicalField this 'f_logSchema))
        (jm_setServer_1 l_logDbInitInfo (JR.lexicalField this 'f_logServer))
        (jm_setPort_1 l_logDbInitInfo (JR.lexicalField this 'f_logPort))
        (jm_setHasRead_1 l_logDbInitInfo t)
        (jm_write_0 l_logDbInitInfo)
        (setf l_staticPagesDbInitInfo (StaticPagesDbInitInfo.jnew_1 nil))
        (jm_setJdbcDriver_1 l_staticPagesDbInitInfo (JR.lexicalField this 'f_staticPagesJdbcDriver))
        (jm_setName_1 l_staticPagesDbInitInfo (JR.lexicalField this 'f_staticPagesName))
        (jm_setUserName_1 l_staticPagesDbInitInfo (JR.lexicalField this 'f_staticPagesUserName))
        (jm_setPassword_1 l_staticPagesDbInitInfo (JR.lexicalField this 'f_staticPagesPassword))
        (jm_setSchema_1 l_staticPagesDbInitInfo (JR.lexicalField this 'f_staticPagesSchema))
        (jm_setServer_1 l_staticPagesDbInitInfo (JR.lexicalField this 'f_staticPagesServer))
        (jm_setPort_1 l_staticPagesDbInitInfo (JR.lexicalField this 'f_staticPagesPort))
        (jm_setHasRead_1 l_staticPagesDbInitInfo t)
        (jm_write_0 l_staticPagesDbInitInfo)
        (setf l_inventoryDbInitInfo (InventoryDbInitInfo.jnew_1 nil))
        (jm_setJdbcDriver_1 l_inventoryDbInitInfo (JR.lexicalField this 'f_inventoryJdbcDriver))
        (jm_setName_1 l_inventoryDbInitInfo (JR.lexicalField this 'f_inventoryName))
        (jm_setUserName_1 l_inventoryDbInitInfo (JR.lexicalField this 'f_inventoryUserName))
        (jm_setPassword_1 l_inventoryDbInitInfo (JR.lexicalField this 'f_inventoryPassword))
        (jm_setSchema_1 l_inventoryDbInitInfo (JR.lexicalField this 'f_inventorySchema))
        (jm_setServer_1 l_inventoryDbInitInfo (JR.lexicalField this 'f_inventoryServer))
        (jm_setPort_1 l_inventoryDbInitInfo (JR.lexicalField this 'f_inventoryPort))
        (jm_setHasRead_1 l_inventoryDbInitInfo t)
        (jm_write_0 l_inventoryDbInitInfo)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Created DB connection files" this "set()"))))


(JR.classPackage "Initializer" "org.allbinary.business.installer")

