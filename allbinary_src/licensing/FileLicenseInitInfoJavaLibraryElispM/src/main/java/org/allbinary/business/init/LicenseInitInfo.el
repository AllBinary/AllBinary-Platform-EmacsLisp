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
;;;; package org.allbinary.business.init

(defclass LicenseInitInfo (JObject)
  ((f_id :initform nil)
   (f_serverVector :initform nil)))

    
(defun LicenseInitInfo.jnew_0 ()
  (let ((this (make-instance 'LicenseInitInfo)))
    (LicenseInitInfo.jinit_0 this)
    this))

(defun LicenseInitInfo.jinit_0 (this)
    (setf (slot-value this 'f_id) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_serverVector) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getLicenseId_0) (cl-defgeneric jm_getLicenseId_0 (this)))
(cl-defmethod jm_getLicenseId_0 ((this LicenseInitInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))

    
(unless (fboundp 'jm_getServer_1) (cl-defgeneric jm_getServer_1 (this p1)))
(cl-defmethod jm_getServer_1 ((this LicenseInitInfo) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (slot-value (JR.lexicalField this 'f_serverVector) 'f_objectArray) l_index)))))

    
(unless (fboundp 'jm_getNumberOfServers_0) (cl-defgeneric jm_getNumberOfServers_0 (this)))
(cl-defmethod jm_getNumberOfServers_0 ((this LicenseInitInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_serverVector))))))

    
(unless (fboundp 'jm_setLicenseId_1) (cl-defgeneric jm_setLicenseId_1 (this p1)))
(cl-defmethod jm_setLicenseId_1 ((this LicenseInitInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) l_value))))

    
(unless (fboundp 'jm_clearServers_0) (cl-defgeneric jm_clearServers_0 (this)))
(cl-defmethod jm_clearServers_0 ((this LicenseInitInfo))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_serverVector) (BasicArrayListD.jnew_0)))))

    
(unless (fboundp 'jm_setServer_2) (cl-defgeneric jm_setServer_2 (this p1 p2)))
(cl-defmethod jm_setServer_2 ((this LicenseInitInfo) l_value l_index)
  (let ()
    (cl-block jreturn
        (jm_addAt_2 (JR.lexicalField this 'f_serverVector) l_index l_value))))

    
(unless (fboundp 'jm_addServer_1) (cl-defgeneric jm_addServer_1 (this p1)))
(cl-defmethod jm_addServer_1 ((this LicenseInitInfo) l_value)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_serverVector) l_value))))

    
(unless (fboundp 'jm_getServerList_0) (cl-defgeneric jm_getServerList_0 (this)))
(cl-defmethod jm_getServerList_0 ((this LicenseInitInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_serverVector)))))

    
(unless (fboundp 'jm_setServerList_1) (cl-defgeneric jm_setServerList_1 (this p1)))
(cl-defmethod jm_setServerList_1 ((this LicenseInitInfo) l_servers)
  (let ()
    (cl-block jreturn
        (if (eq (DebugFactory.jm_getInstance_0) (NoDebug.jm_getInstance_0))
            (progn
            (setf (JR.lexicalField this 'f_serverVector) l_servers))))))


(JR.classPackage "LicenseInitInfo" "org.allbinary.business.init")

