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

(defclass InstallerInfo (JObject)
  ((f_logUtil :initform nil)))

(defvar InstallerInfo.jcell_instance :jnone)
(defun InstallerInfo.jstatic_instance ()
  (when (eq InstallerInfo.jcell_instance :jnone) (setq InstallerInfo.jcell_instance nil) (setq InstallerInfo.jcell_instance (InstallerInfo.jnew_0)))
  InstallerInfo.jcell_instance)
(defun InstallerInfo.jset_instance (value) (setq InstallerInfo.jcell_instance value))
(gv-define-simple-setter InstallerInfo.jstatic_instance InstallerInfo.jset_instance)

(defvar InstallerInfo.jcell_INITFILENAME :jnone)
(defun InstallerInfo.jstatic_INITFILENAME ()
  (when (eq InstallerInfo.jcell_INITFILENAME :jnone) (setq InstallerInfo.jcell_INITFILENAME nil) (setq InstallerInfo.jcell_INITFILENAME "installerdata.dat"))
  InstallerInfo.jcell_INITFILENAME)
(defun InstallerInfo.jset_INITFILENAME (value) (setq InstallerInfo.jcell_INITFILENAME value))
(gv-define-simple-setter InstallerInfo.jstatic_INITFILENAME InstallerInfo.jset_INITFILENAME)

(defvar InstallerInfo.jcell_PACKAGE :jnone)
(defun InstallerInfo.jstatic_PACKAGE ()
  (when (eq InstallerInfo.jcell_PACKAGE :jnone) (setq InstallerInfo.jcell_PACKAGE nil) (setq InstallerInfo.jcell_PACKAGE (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH)))
  InstallerInfo.jcell_PACKAGE)
(defun InstallerInfo.jset_PACKAGE (value) (setq InstallerInfo.jcell_PACKAGE value))
(gv-define-simple-setter InstallerInfo.jstatic_PACKAGE InstallerInfo.jset_PACKAGE)

(defvar InstallerInfo.jcell_userName :jnone)
(defun InstallerInfo.jstatic_userName ()
  (when (eq InstallerInfo.jcell_userName :jnone) (setq InstallerInfo.jcell_userName nil) (setq InstallerInfo.jcell_userName (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
  InstallerInfo.jcell_userName)
(defun InstallerInfo.jset_userName (value) (setq InstallerInfo.jcell_userName value))
(gv-define-simple-setter InstallerInfo.jstatic_userName InstallerInfo.jset_userName)

(defvar InstallerInfo.jcell_password :jnone)
(defun InstallerInfo.jstatic_password ()
  (when (eq InstallerInfo.jcell_password :jnone) (setq InstallerInfo.jcell_password nil) (setq InstallerInfo.jcell_password (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
  InstallerInfo.jcell_password)
(defun InstallerInfo.jset_password (value) (setq InstallerInfo.jcell_password value))
(gv-define-simple-setter InstallerInfo.jstatic_password InstallerInfo.jset_password)

(defvar InstallerInfo.jcell_hasRead :jnone)
(defun InstallerInfo.jstatic_hasRead ()
  (when (eq InstallerInfo.jcell_hasRead :jnone) (setq InstallerInfo.jcell_hasRead nil) (setq InstallerInfo.jcell_hasRead nil))
  InstallerInfo.jcell_hasRead)
(defun InstallerInfo.jset_hasRead (value) (setq InstallerInfo.jcell_hasRead value))
(gv-define-simple-setter InstallerInfo.jstatic_hasRead InstallerInfo.jset_hasRead)

    
(defun InstallerInfo.jnew_0 ()
  (let ((this (make-instance 'InstallerInfo)))
    (InstallerInfo.jinit_0 this)
    this))

(defun InstallerInfo.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this InstallerInfo))
  (let (l_FILEABPATH l_newFile l_dataOutputStream l_cryptedUserName l_cryptedPassword)
    (cl-block jreturn
        (setf l_FILEABPATH (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (InstallerInfo.jstatic_PACKAGE)) (InstallerInfo.jstatic_INITFILENAME)))
        (condition-case jcaught (progn
            (setf l_newFile (AbFile.jm_createAbFileFromAbPath_1 l_FILEABPATH))
            (jm_createNewFile_0 l_newFile)
            (setf l_dataOutputStream (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) l_newFile))
            (setf l_cryptedUserName (jm_getBytes_0 (jm_encrypt_1 (WeakCrypt.jnew_1 1) (jm_getUserName_0 this))))
            (setf l_cryptedPassword (jm_getBytes_0 (jm_encrypt_1 (WeakCrypt.jnew_1 2) (jm_getPassword_0 this))))
            (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_cryptedUserName))
            (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_cryptedPassword))
            (setf (InstallerInfo.jstatic_hasRead) nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Failed" this "write")))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_read_0) (cl-defgeneric jm_read_0 (this)))
(cl-defmethod jm_read_0 ((this InstallerInfo))
  (let (l_FILEABPATH l_file l_iFile l_iData l_decryptedUserName l_decryptedPassword)
    (cl-block jreturn
        (setf l_FILEABPATH (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (InstallerInfo.jstatic_PACKAGE)) (InstallerInfo.jstatic_INITFILENAME)))
        (condition-case jcaught (progn
            (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_FILEABPATH))
            (if (jm_isFile_0 l_file)
                (progn
                (setf l_iFile (AbFileLocalInputStream.jnew_1 l_file))
                (setf l_iData (AbDataInputStream.jnew_1 l_iFile))
                (setf l_decryptedUserName (JR.newString (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData))))
                (setf l_decryptedPassword (JR.newString (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData))))
                (jm_setUserName_1 this (jm_decrypt_1 (WeakCrypt.jnew_1 1) l_decryptedUserName))
                (jm_setPassword_1 this (jm_decrypt_1 (WeakCrypt.jnew_1 2) l_decryptedPassword)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Not a File - Failed Loading: " (jm_toString_0 l_FILEABPATH)) this "read")))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Failed" this "read"))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun InstallerInfo.jm_setHasRead_1 (l_value)
  (let ()
    (cl-block jreturn
        (setf (InstallerInfo.jstatic_hasRead) l_value))))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this InstallerInfo) l_userName)
  (let ()
    (cl-block jreturn
        (setf (InstallerInfo.jstatic_userName) l_userName))))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this InstallerInfo) l_password)
  (let ()
    (cl-block jreturn
        (setf (InstallerInfo.jstatic_password) l_password))))

    
(unless (fboundp 'jm_updateIfNeeded_0) (cl-defgeneric jm_updateIfNeeded_0 (this)))
(cl-defmethod jm_updateIfNeeded_0 ((this InstallerInfo))
  (let ()
    (cl-block jreturn
        (if (not (InstallerInfo.jstatic_hasRead))
            (progn
            (setf (InstallerInfo.jstatic_hasRead) t)
            (jm_read_0 this)
            (if (or (null (InstallerInfo.jstatic_userName)) (null (InstallerInfo.jstatic_password)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Failed" this "updateIfNeeded"))))))))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this InstallerInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (cl-return-from jreturn (InstallerInfo.jstatic_userName)))))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this InstallerInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (cl-return-from jreturn (InstallerInfo.jstatic_password)))))

    
(unless (fboundp 'jm_isValid_2) (cl-defgeneric jm_isValid_2 (this p1 p2)))
(cl-defmethod jm_isValid_2 ((this InstallerInfo) l_userName l_password)
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (if (and (and (and (not (null (InstallerInfo.jstatic_userName))) (= (JR.compareTo (InstallerInfo.jstatic_userName) l_userName) 0)) (not (null (InstallerInfo.jstatic_password)))) (= (JR.compareTo (InstallerInfo.jstatic_password) l_password) 0))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))


(JR.classPackage "InstallerInfo" "org.allbinary.business.init")

