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
;;;; package org.allbinary.bundle.logic.system.loader

(defclass CryptService (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_abCryptUtil :initform nil)))

    
(defun CryptService.jnew_0 ()
  (let ((this (make-instance 'CryptService)))
    (CryptService.jinit_0 this)
    this))

(defun CryptService.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_abCryptUtil) (AbCryptUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (jm_init_2 (Globals.jm_getInstance_0) (jm_getClassLoader_0 (JR.className this)) "./")
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Set Globals: " (URLGLOBALS.jm_getWebappPath_0)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_getDecryptedInputStream_3) (cl-defgeneric jm_getDecryptedInputStream_3 (this p1 p2 p3)))
(cl-defmethod jm_getDecryptedInputStream_3 ((this CryptService) l_abeClientInformation l_name l_inputStream)
  (let (l_key l_decrypted)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_key (jm_getKey_2 (AbKeys.jm_getInstance_0) l_abeClientInformation l_name))
            (setf l_decrypted (jm_decrypt_2 (JR.lexicalField this 'f_abCryptUtil) l_inputStream l_key))
            (cl-return-from jreturn (ByteArrayInputStream.jnew_1 l_decrypted))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (jm_showLicenseDialog_2 this l_abeClientInformation l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_showLicenseDialog_2 this l_abeClientInformation l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_showLicenseDialog_2) (cl-defgeneric jm_showLicenseDialog_2 (this p1 p2)))
(cl-defmethod jm_showLicenseDialog_2 ((this CryptService) l_abeClientInformation l_e)
  (let (l_basicTextJDialog l_abeLicenseInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e)
            (setf l_basicTextJDialog (BasicTextJDialog.jnew_1 (jm_getMessage_0 l_e)))
            (condition-case jcaught (progn
                (setf l_abeLicenseInterface (jm_getLicenseInstance_1 (AbeLicenseInterfaceFactory.jm_getInstance_0) l_abeClientInformation))
                (if (not (eq l_abeLicenseInterface (AbeNoLicense.jm_getInstance_0)))
                    (progn
                    (if (jm_isValid_0 l_abeLicenseInterface)
                        (progn
                        (jm_setText_1 l_basicTextJDialog "Subscription Invalid")))))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e2 (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e2))) (t (signal (car jcaught) (cdr jcaught))))))
            (jm_addCloseListener_1 l_basicTextJDialog (ExitCloseListener.jnew_0))
            (jm_setVisible_1 l_basicTextJDialog t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e3 (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e3))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "CryptService" "org.allbinary.bundle.logic.system.loader")

