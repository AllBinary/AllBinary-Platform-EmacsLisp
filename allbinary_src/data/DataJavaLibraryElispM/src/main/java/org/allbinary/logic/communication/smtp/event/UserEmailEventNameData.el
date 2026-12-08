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
;;;; package org.allbinary.logic.communication.smtp.event

(defclass UserEmailEventNameData (JObject)
  ((f_eventNameId :initform 0)
   (f_eventHandlerName :initform nil)))

(defvar UserEmailEventNameData.jcell_userNameEvenNameHashMap :jnone)
(defun UserEmailEventNameData.jstatic_userNameEvenNameHashMap ()
  (when (eq UserEmailEventNameData.jcell_userNameEvenNameHashMap :jnone) (setq UserEmailEventNameData.jcell_userNameEvenNameHashMap nil) (setq UserEmailEventNameData.jcell_userNameEvenNameHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0))))
  UserEmailEventNameData.jcell_userNameEvenNameHashMap)
(defun UserEmailEventNameData.jset_userNameEvenNameHashMap (value) (setq UserEmailEventNameData.jcell_userNameEvenNameHashMap value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_userNameEvenNameHashMap UserEmailEventNameData.jset_userNameEvenNameHashMap)

(defvar UserEmailEventNameData.jcell_nextId :jnone)
(defun UserEmailEventNameData.jstatic_nextId ()
  (when (eq UserEmailEventNameData.jcell_nextId :jnone) (setq UserEmailEventNameData.jcell_nextId 0) (setq UserEmailEventNameData.jcell_nextId 0))
  UserEmailEventNameData.jcell_nextId)
(defun UserEmailEventNameData.jset_nextId (value) (setq UserEmailEventNameData.jcell_nextId value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_nextId UserEmailEventNameData.jset_nextId)

(defvar UserEmailEventNameData.jcell_INSTALLER :jnone)
(defun UserEmailEventNameData.jstatic_INSTALLER ()
  (when (eq UserEmailEventNameData.jcell_INSTALLER :jnone) (setq UserEmailEventNameData.jcell_INSTALLER nil) (setq UserEmailEventNameData.jcell_INSTALLER (UserEmailEventNameData.jnew_1 "Installer")))
  UserEmailEventNameData.jcell_INSTALLER)
(defun UserEmailEventNameData.jset_INSTALLER (value) (setq UserEmailEventNameData.jcell_INSTALLER value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_INSTALLER UserEmailEventNameData.jset_INSTALLER)

(defvar UserEmailEventNameData.jcell_EXCEPTION :jnone)
(defun UserEmailEventNameData.jstatic_EXCEPTION ()
  (when (eq UserEmailEventNameData.jcell_EXCEPTION :jnone) (setq UserEmailEventNameData.jcell_EXCEPTION nil) (setq UserEmailEventNameData.jcell_EXCEPTION (UserEmailEventNameData.jnew_1 "Exception")))
  UserEmailEventNameData.jcell_EXCEPTION)
(defun UserEmailEventNameData.jset_EXCEPTION (value) (setq UserEmailEventNameData.jcell_EXCEPTION value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_EXCEPTION UserEmailEventNameData.jset_EXCEPTION)

(defvar UserEmailEventNameData.jcell_LOGGEDEXCEPTION :jnone)
(defun UserEmailEventNameData.jstatic_LOGGEDEXCEPTION ()
  (when (eq UserEmailEventNameData.jcell_LOGGEDEXCEPTION :jnone) (setq UserEmailEventNameData.jcell_LOGGEDEXCEPTION nil) (setq UserEmailEventNameData.jcell_LOGGEDEXCEPTION (UserEmailEventNameData.jnew_1 "Logged Exception")))
  UserEmailEventNameData.jcell_LOGGEDEXCEPTION)
(defun UserEmailEventNameData.jset_LOGGEDEXCEPTION (value) (setq UserEmailEventNameData.jcell_LOGGEDEXCEPTION value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_LOGGEDEXCEPTION UserEmailEventNameData.jset_LOGGEDEXCEPTION)

(defvar UserEmailEventNameData.jcell_ERROR :jnone)
(defun UserEmailEventNameData.jstatic_ERROR ()
  (when (eq UserEmailEventNameData.jcell_ERROR :jnone) (setq UserEmailEventNameData.jcell_ERROR nil) (setq UserEmailEventNameData.jcell_ERROR (UserEmailEventNameData.jnew_1 "Error")))
  UserEmailEventNameData.jcell_ERROR)
(defun UserEmailEventNameData.jset_ERROR (value) (setq UserEmailEventNameData.jcell_ERROR value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_ERROR UserEmailEventNameData.jset_ERROR)

(defvar UserEmailEventNameData.jcell_OUTOFMEMORY :jnone)
(defun UserEmailEventNameData.jstatic_OUTOFMEMORY ()
  (when (eq UserEmailEventNameData.jcell_OUTOFMEMORY :jnone) (setq UserEmailEventNameData.jcell_OUTOFMEMORY nil) (setq UserEmailEventNameData.jcell_OUTOFMEMORY (UserEmailEventNameData.jnew_1 "Out Of Memory Error")))
  UserEmailEventNameData.jcell_OUTOFMEMORY)
(defun UserEmailEventNameData.jset_OUTOFMEMORY (value) (setq UserEmailEventNameData.jcell_OUTOFMEMORY value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_OUTOFMEMORY UserEmailEventNameData.jset_OUTOFMEMORY)

(defvar UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES :jnone)
(defun UserEmailEventNameData.jstatic_ADMINGENERATINGSTATICPAGES ()
  (when (eq UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES :jnone) (setq UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES nil) (setq UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES (UserEmailEventNameData.jnew_1 "Admin Generating Static Pages")))
  UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES)
(defun UserEmailEventNameData.jset_ADMINGENERATINGSTATICPAGES (value) (setq UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_ADMINGENERATINGSTATICPAGES UserEmailEventNameData.jset_ADMINGENERATINGSTATICPAGES)

(defvar UserEmailEventNameData.jcell_STOREERROROCCURRED :jnone)
(defun UserEmailEventNameData.jstatic_STOREERROROCCURRED ()
  (when (eq UserEmailEventNameData.jcell_STOREERROROCCURRED :jnone) (setq UserEmailEventNameData.jcell_STOREERROROCCURRED nil) (setq UserEmailEventNameData.jcell_STOREERROROCCURRED (UserEmailEventNameData.jnew_1 "Store Error Occurred")))
  UserEmailEventNameData.jcell_STOREERROROCCURRED)
(defun UserEmailEventNameData.jset_STOREERROROCCURRED (value) (setq UserEmailEventNameData.jcell_STOREERROROCCURRED value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_STOREERROROCCURRED UserEmailEventNameData.jset_STOREERROROCCURRED)

(defvar UserEmailEventNameData.jcell_STOREOUTOFMEMORY :jnone)
(defun UserEmailEventNameData.jstatic_STOREOUTOFMEMORY ()
  (when (eq UserEmailEventNameData.jcell_STOREOUTOFMEMORY :jnone) (setq UserEmailEventNameData.jcell_STOREOUTOFMEMORY nil) (setq UserEmailEventNameData.jcell_STOREOUTOFMEMORY (UserEmailEventNameData.jnew_1 "Store Out Of Memory Error")))
  UserEmailEventNameData.jcell_STOREOUTOFMEMORY)
(defun UserEmailEventNameData.jset_STOREOUTOFMEMORY (value) (setq UserEmailEventNameData.jcell_STOREOUTOFMEMORY value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_STOREOUTOFMEMORY UserEmailEventNameData.jset_STOREOUTOFMEMORY)

(defvar UserEmailEventNameData.jcell_STORECREATED :jnone)
(defun UserEmailEventNameData.jstatic_STORECREATED ()
  (when (eq UserEmailEventNameData.jcell_STORECREATED :jnone) (setq UserEmailEventNameData.jcell_STORECREATED nil) (setq UserEmailEventNameData.jcell_STORECREATED (UserEmailEventNameData.jnew_1 "Store Created")))
  UserEmailEventNameData.jcell_STORECREATED)
(defun UserEmailEventNameData.jset_STORECREATED (value) (setq UserEmailEventNameData.jcell_STORECREATED value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_STORECREATED UserEmailEventNameData.jset_STORECREATED)

(defvar UserEmailEventNameData.jcell_STOREOPENED :jnone)
(defun UserEmailEventNameData.jstatic_STOREOPENED ()
  (when (eq UserEmailEventNameData.jcell_STOREOPENED :jnone) (setq UserEmailEventNameData.jcell_STOREOPENED nil) (setq UserEmailEventNameData.jcell_STOREOPENED (UserEmailEventNameData.jnew_1 "Store Opened")))
  UserEmailEventNameData.jcell_STOREOPENED)
(defun UserEmailEventNameData.jset_STOREOPENED (value) (setq UserEmailEventNameData.jcell_STOREOPENED value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_STOREOPENED UserEmailEventNameData.jset_STOREOPENED)

(defvar UserEmailEventNameData.jcell_STORECLOSED :jnone)
(defun UserEmailEventNameData.jstatic_STORECLOSED ()
  (when (eq UserEmailEventNameData.jcell_STORECLOSED :jnone) (setq UserEmailEventNameData.jcell_STORECLOSED nil) (setq UserEmailEventNameData.jcell_STORECLOSED (UserEmailEventNameData.jnew_1 "Store Closed")))
  UserEmailEventNameData.jcell_STORECLOSED)
(defun UserEmailEventNameData.jset_STORECLOSED (value) (setq UserEmailEventNameData.jcell_STORECLOSED value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_STORECLOSED UserEmailEventNameData.jset_STORECLOSED)

(defvar UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES :jnone)
(defun UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES ()
  (when (eq UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES :jnone) (setq UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES nil) (setq UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES (UserEmailEventNameData.jnew_1 "Store Generating Static Pages")))
  UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES)
(defun UserEmailEventNameData.jset_STOREGENERATINGSTATICPAGES (value) (setq UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES UserEmailEventNameData.jset_STOREGENERATINGSTATICPAGES)

(defvar UserEmailEventNameData.jcell_PRODUCTISOUT :jnone)
(defun UserEmailEventNameData.jstatic_PRODUCTISOUT ()
  (when (eq UserEmailEventNameData.jcell_PRODUCTISOUT :jnone) (setq UserEmailEventNameData.jcell_PRODUCTISOUT nil) (setq UserEmailEventNameData.jcell_PRODUCTISOUT (UserEmailEventNameData.jnew_1 "Product Is Out")))
  UserEmailEventNameData.jcell_PRODUCTISOUT)
(defun UserEmailEventNameData.jset_PRODUCTISOUT (value) (setq UserEmailEventNameData.jcell_PRODUCTISOUT value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_PRODUCTISOUT UserEmailEventNameData.jset_PRODUCTISOUT)

(defvar UserEmailEventNameData.jcell_PRODUCTISAVAILABLE :jnone)
(defun UserEmailEventNameData.jstatic_PRODUCTISAVAILABLE ()
  (when (eq UserEmailEventNameData.jcell_PRODUCTISAVAILABLE :jnone) (setq UserEmailEventNameData.jcell_PRODUCTISAVAILABLE nil) (setq UserEmailEventNameData.jcell_PRODUCTISAVAILABLE (UserEmailEventNameData.jnew_1 "Product Is Available")))
  UserEmailEventNameData.jcell_PRODUCTISAVAILABLE)
(defun UserEmailEventNameData.jset_PRODUCTISAVAILABLE (value) (setq UserEmailEventNameData.jcell_PRODUCTISAVAILABLE value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_PRODUCTISAVAILABLE UserEmailEventNameData.jset_PRODUCTISAVAILABLE)

(defvar UserEmailEventNameData.jcell_PRODUCTISOLD :jnone)
(defun UserEmailEventNameData.jstatic_PRODUCTISOLD ()
  (when (eq UserEmailEventNameData.jcell_PRODUCTISOLD :jnone) (setq UserEmailEventNameData.jcell_PRODUCTISOLD nil) (setq UserEmailEventNameData.jcell_PRODUCTISOLD (UserEmailEventNameData.jnew_1 "Product Is Old")))
  UserEmailEventNameData.jcell_PRODUCTISOLD)
(defun UserEmailEventNameData.jset_PRODUCTISOLD (value) (setq UserEmailEventNameData.jcell_PRODUCTISOLD value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_PRODUCTISOLD UserEmailEventNameData.jset_PRODUCTISOLD)

(defvar UserEmailEventNameData.jcell_PRODUCTISONSALE :jnone)
(defun UserEmailEventNameData.jstatic_PRODUCTISONSALE ()
  (when (eq UserEmailEventNameData.jcell_PRODUCTISONSALE :jnone) (setq UserEmailEventNameData.jcell_PRODUCTISONSALE nil) (setq UserEmailEventNameData.jcell_PRODUCTISONSALE (UserEmailEventNameData.jnew_1 "Product Is On Sale")))
  UserEmailEventNameData.jcell_PRODUCTISONSALE)
(defun UserEmailEventNameData.jset_PRODUCTISONSALE (value) (setq UserEmailEventNameData.jcell_PRODUCTISONSALE value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_PRODUCTISONSALE UserEmailEventNameData.jset_PRODUCTISONSALE)

(defvar UserEmailEventNameData.jcell_PRODUCTSALEISOVER :jnone)
(defun UserEmailEventNameData.jstatic_PRODUCTSALEISOVER ()
  (when (eq UserEmailEventNameData.jcell_PRODUCTSALEISOVER :jnone) (setq UserEmailEventNameData.jcell_PRODUCTSALEISOVER nil) (setq UserEmailEventNameData.jcell_PRODUCTSALEISOVER (UserEmailEventNameData.jnew_1 "Product Sale Is Over")))
  UserEmailEventNameData.jcell_PRODUCTSALEISOVER)
(defun UserEmailEventNameData.jset_PRODUCTSALEISOVER (value) (setq UserEmailEventNameData.jcell_PRODUCTSALEISOVER value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_PRODUCTSALEISOVER UserEmailEventNameData.jset_PRODUCTSALEISOVER)

(defvar UserEmailEventNameData.jcell_ORDERPREPROCESSING :jnone)
(defun UserEmailEventNameData.jstatic_ORDERPREPROCESSING ()
  (when (eq UserEmailEventNameData.jcell_ORDERPREPROCESSING :jnone) (setq UserEmailEventNameData.jcell_ORDERPREPROCESSING nil) (setq UserEmailEventNameData.jcell_ORDERPREPROCESSING (UserEmailEventNameData.jnew_1 (OrderHistoryData.jstatic_PREPROCESSING))))
  UserEmailEventNameData.jcell_ORDERPREPROCESSING)
(defun UserEmailEventNameData.jset_ORDERPREPROCESSING (value) (setq UserEmailEventNameData.jcell_ORDERPREPROCESSING value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_ORDERPREPROCESSING UserEmailEventNameData.jset_ORDERPREPROCESSING)

(defvar UserEmailEventNameData.jcell_ORDERPROCESSING :jnone)
(defun UserEmailEventNameData.jstatic_ORDERPROCESSING ()
  (when (eq UserEmailEventNameData.jcell_ORDERPROCESSING :jnone) (setq UserEmailEventNameData.jcell_ORDERPROCESSING nil) (setq UserEmailEventNameData.jcell_ORDERPROCESSING (UserEmailEventNameData.jnew_1 (OrderHistoryData.jstatic_PROCESSING))))
  UserEmailEventNameData.jcell_ORDERPROCESSING)
(defun UserEmailEventNameData.jset_ORDERPROCESSING (value) (setq UserEmailEventNameData.jcell_ORDERPROCESSING value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_ORDERPROCESSING UserEmailEventNameData.jset_ORDERPROCESSING)

(defvar UserEmailEventNameData.jcell_ORDERCANCELLED :jnone)
(defun UserEmailEventNameData.jstatic_ORDERCANCELLED ()
  (when (eq UserEmailEventNameData.jcell_ORDERCANCELLED :jnone) (setq UserEmailEventNameData.jcell_ORDERCANCELLED nil) (setq UserEmailEventNameData.jcell_ORDERCANCELLED (UserEmailEventNameData.jnew_1 (OrderHistoryData.jstatic_CANCELLED))))
  UserEmailEventNameData.jcell_ORDERCANCELLED)
(defun UserEmailEventNameData.jset_ORDERCANCELLED (value) (setq UserEmailEventNameData.jcell_ORDERCANCELLED value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_ORDERCANCELLED UserEmailEventNameData.jset_ORDERCANCELLED)

(defvar UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED :jnone)
(defun UserEmailEventNameData.jstatic_ORDERPARTIALLYSHIPPED ()
  (when (eq UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED :jnone) (setq UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED nil) (setq UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED (UserEmailEventNameData.jnew_1 (OrderHistoryData.jstatic_PARTIALLYSHIPPED))))
  UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED)
(defun UserEmailEventNameData.jset_ORDERPARTIALLYSHIPPED (value) (setq UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_ORDERPARTIALLYSHIPPED UserEmailEventNameData.jset_ORDERPARTIALLYSHIPPED)

(defvar UserEmailEventNameData.jcell_ORDERSHIPPED :jnone)
(defun UserEmailEventNameData.jstatic_ORDERSHIPPED ()
  (when (eq UserEmailEventNameData.jcell_ORDERSHIPPED :jnone) (setq UserEmailEventNameData.jcell_ORDERSHIPPED nil) (setq UserEmailEventNameData.jcell_ORDERSHIPPED (UserEmailEventNameData.jnew_1 (OrderHistoryData.jstatic_SHIPPED))))
  UserEmailEventNameData.jcell_ORDERSHIPPED)
(defun UserEmailEventNameData.jset_ORDERSHIPPED (value) (setq UserEmailEventNameData.jcell_ORDERSHIPPED value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_ORDERSHIPPED UserEmailEventNameData.jset_ORDERSHIPPED)

(defvar UserEmailEventNameData.jcell_QUOTEREQUEST :jnone)
(defun UserEmailEventNameData.jstatic_QUOTEREQUEST ()
  (when (eq UserEmailEventNameData.jcell_QUOTEREQUEST :jnone) (setq UserEmailEventNameData.jcell_QUOTEREQUEST nil) (setq UserEmailEventNameData.jcell_QUOTEREQUEST (UserEmailEventNameData.jnew_1 "Quote Request")))
  UserEmailEventNameData.jcell_QUOTEREQUEST)
(defun UserEmailEventNameData.jset_QUOTEREQUEST (value) (setq UserEmailEventNameData.jcell_QUOTEREQUEST value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_QUOTEREQUEST UserEmailEventNameData.jset_QUOTEREQUEST)

(defvar UserEmailEventNameData.jcell_NEWPASSWORD :jnone)
(defun UserEmailEventNameData.jstatic_NEWPASSWORD ()
  (when (eq UserEmailEventNameData.jcell_NEWPASSWORD :jnone) (setq UserEmailEventNameData.jcell_NEWPASSWORD nil) (setq UserEmailEventNameData.jcell_NEWPASSWORD (UserEmailEventNameData.jnew_1 "New Password")))
  UserEmailEventNameData.jcell_NEWPASSWORD)
(defun UserEmailEventNameData.jset_NEWPASSWORD (value) (setq UserEmailEventNameData.jcell_NEWPASSWORD value))
(gv-define-simple-setter UserEmailEventNameData.jstatic_NEWPASSWORD UserEmailEventNameData.jset_NEWPASSWORD)

    
(defun UserEmailEventNameData.jnew_1 (l_eventHandlerName)
  (let ((this (make-instance 'UserEmailEventNameData)))
    (UserEmailEventNameData.jinit_1 this l_eventHandlerName)
    this))

(defun UserEmailEventNameData.jinit_1 (this l_eventHandlerName)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_eventHandlerName) l_eventHandlerName)
        (jm_initNextId_0 this)
        (jm_put_2 (UserEmailEventNameData.jstatic_userNameEvenNameHashMap) (JR.lexicalField this 'f_eventHandlerName) this)))
  this)

    
(unless (fboundp 'jm_initNextId_0) (cl-defgeneric jm_initNextId_0 (this)))
(cl-defmethod jm_initNextId_0 ((this UserEmailEventNameData))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_eventNameId) (UserEmailEventNameData.jstatic_nextId))
        (setf (UserEmailEventNameData.jstatic_nextId) (JR.i32 (+ (UserEmailEventNameData.jstatic_nextId) 1))))))

    
(unless (fboundp 'jm_isEvent_1) (cl-defgeneric jm_isEvent_1 (this p1)))
(cl-defmethod jm_isEvent_1 ((this UserEmailEventNameData) l_userEmailEventNameString)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_containsKey_1 (UserEmailEventNameData.jstatic_userNameEvenNameHashMap) l_userEmailEventNameString)))))

    
(defun UserEmailEventNameData.jm_getInstance_1 (l_userEmailEventNameString)
  (let (l_userEmailEventNameData)
    (cl-block jreturn
        (setf l_userEmailEventNameData (jm_get_1 (UserEmailEventNameData.jstatic_userNameEvenNameHashMap) l_userEmailEventNameString))
        (if (null l_userEmailEventNameData)
            (progn
            (JR.throw (JR.newException "Exception")))
            (progn
            (cl-return-from jreturn l_userEmailEventNameData))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this UserEmailEventNameData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_eventHandlerName)))))


(JR.classPackage "UserEmailEventNameData" "org.allbinary.logic.communication.smtp.event")

