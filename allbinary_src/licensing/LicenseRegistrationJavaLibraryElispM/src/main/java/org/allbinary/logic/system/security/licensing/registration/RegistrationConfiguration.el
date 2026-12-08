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
;;;; package org.allbinary.logic.system.security.licensing.registration

(defclass RegistrationConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_registrationCode :initform nil)
   (f_NAME :initform nil)
   (f_FILE :initform nil)))

(defvar RegistrationConfiguration.jcell_SINGLETON :jnone)
(defun RegistrationConfiguration.jstatic_SINGLETON ()
  (when (eq RegistrationConfiguration.jcell_SINGLETON :jnone) (setq RegistrationConfiguration.jcell_SINGLETON nil) (setq RegistrationConfiguration.jcell_SINGLETON (RegistrationConfiguration.jnew_0)))
  RegistrationConfiguration.jcell_SINGLETON)
(defun RegistrationConfiguration.jset_SINGLETON (value) (setq RegistrationConfiguration.jcell_SINGLETON value))
(gv-define-simple-setter RegistrationConfiguration.jstatic_SINGLETON RegistrationConfiguration.jset_SINGLETON)

    
(defun RegistrationConfiguration.jnew_0 ()
  (let ((this (make-instance 'RegistrationConfiguration)))
    (RegistrationConfiguration.jinit_0 this)
    this))

(defun RegistrationConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_registrationCode) "No Registration Code")
    (setf (slot-value this 'f_NAME) "registrationid")
    (setf (slot-value this 'f_FILE) "Registration.dat")
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isFile_1 (FileFactory.jm_getInstance_0) (JR.lexicalField this 'f_FILE))
                (progn
                (jm_read_0 this))
                (progn
                (jm_write_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(defun RegistrationConfiguration.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RegistrationConfiguration.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_read_0) (cl-defgeneric jm_read_0 (this)))
(cl-defmethod jm_read_0 ((this RegistrationConfiguration))
  (let (l_fileInputStreamFactory l_fileInputStream l_dataInputStream)
    (cl-block jreturn
        (setf l_fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
        (setf l_fileInputStream (jm_getFileInputStreamInstance_2 l_fileInputStreamFactory (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.lexicalField this 'f_FILE)))
        (setf l_dataInputStream (DataInputStream.jnew_1 l_fileInputStream))
        (jm_setRegistrationCode_1 this (jm_readUTF_0 l_dataInputStream))
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Read Configuration: ") (jm_toString_0 this))) this "read"))))

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this RegistrationConfiguration))
  (let (l_dataOutputStream l_fileInputStreamFactory l_fileOutputStream)
    (cl-block jreturn
        (setf l_dataOutputStream nil)
        (unwind-protect (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Write Configuration: ") (jm_toString_0 this))) this "write")
            (setf l_fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
            (setf l_fileOutputStream (jm_getFileOutputStreamInstance_2 l_fileInputStreamFactory (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.lexicalField this 'f_FILE)))
            (setf l_dataOutputStream (AbDataOutputStream.jnew_1 l_fileOutputStream))
            (jm_writeUTF_1 l_dataOutputStream (jm_getRegistrationCode_0 this))
            (jm_flush_0 l_dataOutputStream))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_dataOutputStream))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this RegistrationConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Registration Code: ") (jm_getRegistrationCode_0 this)))))))

    
(unless (fboundp 'jm_setRegistrationCode_1) (cl-defgeneric jm_setRegistrationCode_1 (this p1)))
(cl-defmethod jm_setRegistrationCode_1 ((this RegistrationConfiguration) l_registrationCode)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_registrationCode) l_registrationCode))))

    
(unless (fboundp 'jm_getRegistrationCode_0) (cl-defgeneric jm_getRegistrationCode_0 (this)))
(cl-defmethod jm_getRegistrationCode_0 ((this RegistrationConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_registrationCode)))))


(JR.classPackage "RegistrationConfiguration" "org.allbinary.logic.system.security.licensing.registration")

