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

(defclass LicenseInitInfoUtil (JObject)
  ((f_logUtil :initform nil)
   (f_stringUtil :initform nil)
   (f_INITFILENAME :initform nil)
   (f_ABOUT :initform nil)
   (f_PRIVACY_POLICY :initform nil)
   (f_filePath :initform nil)))

(defvar LicenseInitInfoUtil.jcell_instance :jnone)
(defun LicenseInitInfoUtil.jstatic_instance ()
  (when (eq LicenseInitInfoUtil.jcell_instance :jnone) (setq LicenseInitInfoUtil.jcell_instance nil) (setq LicenseInitInfoUtil.jcell_instance (LicenseInitInfoUtil.jnew_0)))
  LicenseInitInfoUtil.jcell_instance)
(defun LicenseInitInfoUtil.jset_instance (value) (setq LicenseInitInfoUtil.jcell_instance value))
(gv-define-simple-setter LicenseInitInfoUtil.jstatic_instance LicenseInitInfoUtil.jset_instance)

(defun LicenseInitInfoUtil.jnew_0 ()
  (let ((this (make-instance 'LicenseInitInfoUtil)))
    (LicenseInitInfoUtil.jinit_0 this)
    this))

(defun LicenseInitInfoUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_INITFILENAME) "licenseinitdata.dat")
    (setf (slot-value this 'f_ABOUT) "about")
    (setf (slot-value this 'f_PRIVACY_POLICY) "privacy_policy")
    (setf (slot-value this 'f_filePath) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
  this)

    
(defun LicenseInitInfoUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LicenseInitInfoUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_setFilePath_1) (cl-defgeneric jm_setFilePath_1 (this p1)))
(cl-defmethod jm_setFilePath_1 ((this LicenseInitInfoUtil) l_filePath)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_filePath) l_filePath))))

    
(unless (fboundp 'jm_write_1) (cl-defgeneric jm_write_1 (this p1)))
(cl-defmethod jm_write_1 ((this LicenseInitInfoUtil) l_initData)
  (let (l_tsUtil l_dataOutputStream l_licenseIdCrypted l_numberOfLicenseServers l_licenseServerCrypted l_index)
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_filePath) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
            (progn
            (setf (JR.lexicalField this 'f_filePath) (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH)))))
        (condition-case jcaught (progn
            (setf l_tsUtil (TsUtil.jm_getInstance_0))
            (setf l_dataOutputStream (jm_getInstance_2 (DataOutputStreamFactory.jm_getInstance_0) (JR.lexicalField this 'f_filePath) (JR.lexicalField this 'f_INITFILENAME)))
            (setf l_licenseIdCrypted (jm_getByteArray_1 l_tsUtil (jm_encrypt_1 (WeakCrypt.jnew_1 1) (jm_getLicenseId_0 l_initData))))
            (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_licenseIdCrypted))
            (setf l_numberOfLicenseServers (jm_getNumberOfServers_0 l_initData))
            (jm_writeInt_1 l_dataOutputStream l_numberOfLicenseServers)
            (setf l_licenseServerCrypted nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_numberOfLicenseServers)
                    (cl-block jcontinue
                (setf l_licenseServerCrypted (jm_getByteArray_1 l_tsUtil (jm_encrypt_1 (WeakCrypt.jnew_1 3) (jm_getServer_1 l_initData l_index))))
                (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_licenseServerCrypted)))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Command Failed: " (JR.lexicalField this 'f_INITFILENAME)) this "write" l_e)
            (jm_delete_2 (FileStreamFactory.jm_getInstance_0) (JR.lexicalField this 'f_filePath) (JR.lexicalField this 'f_INITFILENAME))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_read_0) (cl-defgeneric jm_read_0 (this)))
(cl-defmethod jm_read_0 ((this LicenseInitInfoUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_readAgain_1 this 0)))))

    
(unless (fboundp 'jm_readAgain_1) (cl-defgeneric jm_readAgain_1 (this p1)))
(cl-defmethod jm_readAgain_1 ((this LicenseInitInfoUtil) l_initializeCounter)
  (let (l_METHOD_NAME l_fileStreamFactory l_iFile l_iData l_initInfo l_decodedByteArray l_licenseIdDecoded l_numberOfLicenseServers l_NEXT_FILE l_licenseServerDecoded l_index)
    (cl-block jreturn
        (setf l_METHOD_NAME "readAgain")
        (if (eq (JR.lexicalField this 'f_filePath) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
            (progn
            (setf (JR.lexicalField this 'f_filePath) (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH)))))
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "LicenseInitInfo File: " (JR.lexicalField this 'f_INITFILENAME)) this l_METHOD_NAME)
            (setf l_fileStreamFactory (FileStreamFactory.jm_getInstance_0))
            (setf l_iFile (jm_getFileInputStreamInstance_2 l_fileStreamFactory (JR.lexicalField this 'f_filePath) (JR.lexicalField this 'f_INITFILENAME)))
            (if (not (null l_iFile))
                (progn
                (setf l_iData (AbDataInputStream.jnew_1 l_iFile))
                (setf l_initInfo (LicenseInitInfo.jnew_0))
                (setf l_decodedByteArray (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData)))
                (setf l_licenseIdDecoded (JR.newString l_decodedByteArray))
                (jm_setLicenseId_1 l_initInfo (jm_decrypt_1 (WeakCrypt.jnew_1 1) l_licenseIdDecoded))
                (setf l_numberOfLicenseServers (jm_readInt_0 l_iData))
                (setf l_NEXT_FILE (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_NEXT)) " License Server From File: ")))
                (setf l_licenseServerDecoded nil)
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_numberOfLicenseServers)
                        (cl-block jcontinue
                    (setf l_decodedByteArray (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData)))
                    (setf l_licenseServerDecoded (JR.newString l_decodedByteArray))
                    (jm_setServer_2 l_initInfo (jm_decrypt_1 (WeakCrypt.jnew_1 3) l_licenseServerDecoded) l_index)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat l_NEXT_FILE (jm_getServer_1 l_initInfo l_index)) this l_METHOD_NAME))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (cl-return-from jreturn l_initInfo))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Could Not Load License InitInfo: " (JR.lexicalField this 'f_INITFILENAME))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (condition-case jcaught (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Command Failed: " (JR.lexicalField this 'f_INITFILENAME)) this l_METHOD_NAME l_e)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "LicenseInitInfo Read Retry: " (JR.lexicalField this 'f_INITFILENAME)) this "readAgain()" l_e2))) (t (signal (car jcaught) (cdr jcaught))))))
            (JR.throw (JR.newException "Exception" (JR.concat "LicenseInitInfo Read Error: " (JR.lexicalField this 'f_INITFILENAME)))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getFilePath_0) (cl-defgeneric jm_getFilePath_0 (this)))
(cl-defmethod jm_getFilePath_0 ((this LicenseInitInfoUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_filePath)))))


(JR.classPackage "LicenseInitInfoUtil" "org.allbinary.business.init")

