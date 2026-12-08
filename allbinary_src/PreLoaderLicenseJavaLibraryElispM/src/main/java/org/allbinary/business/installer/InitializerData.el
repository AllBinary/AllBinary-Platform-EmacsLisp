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

(defclass InitializerData (JObject)
  ((f_DBUSER :initform nil)
   (f_DBPASSWORD :initform nil)
   (f_ADMINJDBCDRIVER :initform nil)
   (f_ADMINSCHEMA :initform nil)
   (f_ADMINSERVER :initform nil)
   (f_ADMINPORT :initform nil)
   (f_CUSTOMERJDBCDRIVER :initform nil)
   (f_CUSTOMERNAME :initform nil)
   (f_CUSTOMERUSERNAME :initform nil)
   (f_CUSTOMERPASSWORD :initform nil)
   (f_CUSTOMERSCHEMA :initform nil)
   (f_CUSTOMERSERVER :initform nil)
   (f_CUSTOMERPORT :initform nil)
   (f_HISTORYJDBCDRIVER :initform nil)
   (f_HISTORYNAME :initform nil)
   (f_HISTORYUSERNAME :initform nil)
   (f_HISTORYPASSWORD :initform nil)
   (f_HISTORYSCHEMA :initform nil)
   (f_HISTORYSERVER :initform nil)
   (f_HISTORYPORT :initform nil)
   (f_LOGJDBCDRIVER :initform nil)
   (f_LOGNAME :initform nil)
   (f_LOGUSERNAME :initform nil)
   (f_LOGPASSWORD :initform nil)
   (f_LOGSCHEMA :initform nil)
   (f_LOGSERVER :initform nil)
   (f_LOGPORT :initform nil)
   (f_INVENTORYJDBCDRIVER :initform nil)
   (f_INVENTORYNAME :initform nil)
   (f_INVENTORYUSERNAME :initform nil)
   (f_INVENTORYPASSWORD :initform nil)
   (f_INVENTORYSCHEMA :initform nil)
   (f_INVENTORYSERVER :initform nil)
   (f_INVENTORYPORT :initform nil)
   (f_STATICPAGESJDBCDRIVER :initform nil)
   (f_STATICPAGESNAME :initform nil)
   (f_STATICPAGESUSERNAME :initform nil)
   (f_STATICPAGESPASSWORD :initform nil)
   (f_STATICPAGESSCHEMA :initform nil)
   (f_STATICPAGESSERVER :initform nil)
   (f_STATICPAGESPORT :initform nil)))

(defvar InitializerData.jcell_instance :jnone)
(defun InitializerData.jstatic_instance ()
  (when (eq InitializerData.jcell_instance :jnone) (setq InitializerData.jcell_instance nil) (setq InitializerData.jcell_instance (InitializerData.jnew_0)))
  InitializerData.jcell_instance)
(defun InitializerData.jset_instance (value) (setq InitializerData.jcell_instance value))
(gv-define-simple-setter InitializerData.jstatic_instance InitializerData.jset_instance)

(defun InitializerData.jnew_0 ()
  (let ((this (make-instance 'InitializerData)))
    (InitializerData.jinit_0 this)
    this))

(defun InitializerData.jinit_0 (this)
    (setf (slot-value this 'f_DBUSER) "DBUSER")
    (setf (slot-value this 'f_DBPASSWORD) "DBPASSWORD")
    (setf (slot-value this 'f_ADMINJDBCDRIVER) "ADMIN_JDBCDRIVER")
    (setf (slot-value this 'f_ADMINSCHEMA) "ADMINSCHEMA")
    (setf (slot-value this 'f_ADMINSERVER) "ADMINSERVER")
    (setf (slot-value this 'f_ADMINPORT) "ADMINPORT")
    (setf (slot-value this 'f_CUSTOMERJDBCDRIVER) "CUSTOMER_JDBCDRIVER")
    (setf (slot-value this 'f_CUSTOMERNAME) "CUSTOMERNAME")
    (setf (slot-value this 'f_CUSTOMERUSERNAME) "CUSTOMERUSERNAME")
    (setf (slot-value this 'f_CUSTOMERPASSWORD) "CUSTOMERPASSWORD")
    (setf (slot-value this 'f_CUSTOMERSCHEMA) "CUSTOMERSCHEMA")
    (setf (slot-value this 'f_CUSTOMERSERVER) "CUSTOMERSERVER")
    (setf (slot-value this 'f_CUSTOMERPORT) "CUSTOMERPORT")
    (setf (slot-value this 'f_HISTORYJDBCDRIVER) "HISTORY_JDBCDRIVER")
    (setf (slot-value this 'f_HISTORYNAME) "HISTORYNAME")
    (setf (slot-value this 'f_HISTORYUSERNAME) "HISTORYUSERNAME")
    (setf (slot-value this 'f_HISTORYPASSWORD) "HISTORYPASSWORD")
    (setf (slot-value this 'f_HISTORYSCHEMA) "HISTORYSCHEMA")
    (setf (slot-value this 'f_HISTORYSERVER) "HISTORYSERVER")
    (setf (slot-value this 'f_HISTORYPORT) "HISTORYPORT")
    (setf (slot-value this 'f_LOGJDBCDRIVER) "LOG_JDBCDRIVER")
    (setf (slot-value this 'f_LOGNAME) "LOGNAME")
    (setf (slot-value this 'f_LOGUSERNAME) "LOGUSERNAME")
    (setf (slot-value this 'f_LOGPASSWORD) "LOGPASSWORD")
    (setf (slot-value this 'f_LOGSCHEMA) "LOGSCHEMA")
    (setf (slot-value this 'f_LOGSERVER) "LOGSERVER")
    (setf (slot-value this 'f_LOGPORT) "LOGPORT")
    (setf (slot-value this 'f_INVENTORYJDBCDRIVER) "INVENTORY_JDBCDRIVER")
    (setf (slot-value this 'f_INVENTORYNAME) "INVENTORYNAME")
    (setf (slot-value this 'f_INVENTORYUSERNAME) "INVENTORYUSERNAME")
    (setf (slot-value this 'f_INVENTORYPASSWORD) "INVENTORYPASSWORD")
    (setf (slot-value this 'f_INVENTORYSCHEMA) "INVENTORYSCHEMA")
    (setf (slot-value this 'f_INVENTORYSERVER) "INVENTORYSERVER")
    (setf (slot-value this 'f_INVENTORYPORT) "INVENTORYPORT")
    (setf (slot-value this 'f_STATICPAGESJDBCDRIVER) "STATICPAGES_JDBCDRIVER")
    (setf (slot-value this 'f_STATICPAGESNAME) "STATICPAGESNAME")
    (setf (slot-value this 'f_STATICPAGESUSERNAME) "STATICPAGESUSERNAME")
    (setf (slot-value this 'f_STATICPAGESPASSWORD) "STATICPAGESPASSWORD")
    (setf (slot-value this 'f_STATICPAGESSCHEMA) "STATICPAGESSCHEMA")
    (setf (slot-value this 'f_STATICPAGESSERVER) "STATICPAGESSERVER")
    (setf (slot-value this 'f_STATICPAGESPORT) "STATICPAGESPORT")
  this)

    
(defun InitializerData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InitializerData.jstatic_instance)))))

    
(unless (fboundp 'jm_getJdbcDriverSolutionInfo_0) (cl-defgeneric jm_getJdbcDriverSolutionInfo_0 (this)))
(cl-defmethod jm_getJdbcDriverSolutionInfo_0 ((this InitializerData))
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


(JR.classPackage "InitializerData" "org.allbinary.business.installer")

