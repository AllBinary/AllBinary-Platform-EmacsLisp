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
;;;; package org.allbinary.business.init.db

(defclass DbInitInfo (DbConnectionInfo)
  ((f_commonStrings :initform nil)
   (f_directory :initform nil)
   (f_httpData :initform nil)
   (f_GET_URL :initform nil)
   (f_PACKAGE :initform nil)
   (f_initFileName :initform nil)
   (f_hasRead :initform nil)))

    
(defun DbInitInfo.jnew_2 (l_initFileName l_read)
  (let ((this (make-instance 'DbInitInfo)))
    (DbInitInfo.jinit_2 this l_initFileName l_read)
    this))

(defun DbInitInfo.jinit_2 (this l_initFileName l_read)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbConnectionInfo" 0 this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0))
    (setf (slot-value this 'f_httpData) (HttpData.jm_getInstance_0))
    (setf (slot-value this 'f_GET_URL) "getUrl")
    (setf (slot-value this 'f_PACKAGE) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_DBINITPATH))
    
    (setf (slot-value this 'f_hasRead) nil) nil)
        (setf (JR.lexicalField this 'f_initFileName) l_initFileName)
        (if l_read
            (progn
            (jm_updateIfNeeded_0 this))
            (progn
            (jm_setHasRead_1 this t)))))
  this)

    
(unless (fboundp 'jm_getUrl_0) (cl-defgeneric jm_getUrl_0 (this)))
(cl-defmethod jm_getUrl_0 ((this DbInitInfo))
  (let (l_url)
    (cl-block jreturn
        (setf l_url (JR.superCall (quote DbConnectionInfo) (function jm_getUrl_0) this))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
            (progn
            (PreLogUtil.jm_put_3 (JR.concat (slot-value (JR.lexicalField this 'f_httpData) 'f_URL_LABEL) l_url) this (JR.lexicalField this 'f_GET_URL))))
        (cl-return-from jreturn l_url))))

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this DbInitInfo))
  (let (l_PATH l_FILEABPATH l_newFile l_dataOutputStream l_cryptedJdbcDriver l_cryptedName l_cryptedUserName l_cryptedPassword l_cryptedSchema l_cryptedServer l_cryptedPort)
    (cl-block jreturn
        (setf l_PATH (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.lexicalField this 'f_PACKAGE)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (jm_create_1 (JR.lexicalField this 'f_directory) l_PATH)
        (setf l_FILEABPATH (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.lexicalField this 'f_PACKAGE)) (JR.lexicalField this 'f_initFileName)))
        (condition-case jcaught (progn
            (setf l_newFile (AbFile.jm_createAbFileFromAbPath_1 l_FILEABPATH))
            (jm_createNewFile_0 l_newFile)
            (setf l_dataOutputStream (jm_getInstanceForAbFile_1 (DataOutputStreamFactory.jm_getInstance_0) l_newFile))
            (unwind-protect (progn
                (setf l_cryptedJdbcDriver (jm_getBytes_0 (jm_encrypt_1 (WeakCrypt.jnew_1 1) (jm_getJdbcDriver_0 this))))
                (setf l_cryptedName (jm_getBytes_0 (jm_encrypt_1 (WeakCrypt.jnew_1 2) (jm_getName_0 this))))
                (setf l_cryptedUserName (jm_getBytes_0 (jm_encrypt_1 (WeakCrypt.jnew_1 3) (jm_getUserName_0 this))))
                (setf l_cryptedPassword (jm_getBytes_0 (jm_encrypt_1 (WeakCrypt.jnew_1 4) (jm_getPassword_0 this))))
                (setf l_cryptedSchema (jm_getBytes_0 (jm_encrypt_1 (WeakCrypt.jnew_1 5) (jm_getSchema_0 this))))
                (setf l_cryptedServer (jm_getBytes_0 (jm_encrypt_1 (WeakCrypt.jnew_1 6) (jm_getServer_0 this))))
                (setf l_cryptedPort (jm_getBytes_0 (jm_encrypt_1 (WeakCrypt.jnew_1 7) (jm_getPort_0 this))))
                (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_cryptedJdbcDriver))
                (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_cryptedName))
                (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_cryptedUserName))
                (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_cryptedPassword))
                (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_cryptedSchema))
                (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_cryptedServer))
                (jm_writeUTF_1 l_dataOutputStream (DatabaseEncoder.jm_encode_1 l_cryptedPort))
                (setf (JR.lexicalField this 'f_hasRead) nil))
                (progn
                (jm_close_1 (StreamUtil.jm_getInstance_0) l_dataOutputStream)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (JR.concat "Failed Write: " (jm_toString_0 l_FILEABPATH)) this "write" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_load_0) (cl-defgeneric jm_load_0 (this)))
(cl-defmethod jm_load_0 ((this DbInitInfo))
  (let (l_FILEABPATH l_file l_iFile l_iData l_decryptedJdbcDriver l_decryptedName l_decryptedUserName l_decryptedPassword l_decryptedSchema l_decryptedServer l_decryptedPort l_stringUtil)
    (cl-block jreturn
        (setf l_FILEABPATH (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.lexicalField this 'f_PACKAGE)) (JR.lexicalField this 'f_initFileName)))
        (condition-case jcaught (progn
            (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_FILEABPATH))
            (if (jm_isFile_0 l_file)
                (progn
                (setf l_iFile (AbFileInputStream.jm_createFromAbFile_1 l_file))
                (setf l_iData (AbDataInputStream.jnew_1 l_iFile))
                (unwind-protect (progn
                    (setf l_decryptedJdbcDriver (JR.newString (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData))))
                    (setf l_decryptedName (JR.newString (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData))))
                    (setf l_decryptedUserName (JR.newString (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData))))
                    (setf l_decryptedPassword (JR.newString (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData))))
                    (setf l_decryptedSchema (JR.newString (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData))))
                    (setf l_decryptedServer (JR.newString (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData))))
                    (setf l_decryptedPort (JR.newString (DatabaseEncoder.jm_decode_1 (jm_readUTF_0 l_iData))))
                    (jm_setJdbcDriver_1 this (jm_decrypt_1 (WeakCrypt.jnew_1 1) l_decryptedJdbcDriver))
                    (jm_setName_1 this (jm_decrypt_1 (WeakCrypt.jnew_1 2) l_decryptedName))
                    (jm_setUserName_1 this (jm_decrypt_1 (WeakCrypt.jnew_1 3) l_decryptedUserName))
                    (jm_setPassword_1 this (jm_decrypt_1 (WeakCrypt.jnew_1 4) l_decryptedPassword))
                    (jm_setSchema_1 this (jm_decrypt_1 (WeakCrypt.jnew_1 5) l_decryptedSchema))
                    (jm_setServer_1 this (jm_decrypt_1 (WeakCrypt.jnew_1 6) l_decryptedServer))
                    (jm_setPort_1 this (jm_decrypt_1 (WeakCrypt.jnew_1 7) l_decryptedPort))
                    (setf l_stringUtil (StringUtil.jm_getInstance_0)))
                    (progn
                    (jm_close_1 (StreamUtil.jm_getInstance_0) l_iData))))
                (progn
                (setf (JR.lexicalField this 'f_hasRead) nil)
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
                    (progn
                    (PreLogUtil.jm_put_3 (JR.concat "Not a File - Failed Loading: " (jm_toString_0 l_FILEABPATH)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (JR.concat "Failed Loading: " (jm_toString_0 l_FILEABPATH)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setHasRead_1) (cl-defgeneric jm_setHasRead_1 (this p1)))
(cl-defmethod jm_setHasRead_1 ((this DbInitInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hasRead) l_value))))

    
(unless (fboundp 'jm_updateIfNeeded_0) (cl-defgeneric jm_updateIfNeeded_0 (this)))
(cl-defmethod jm_updateIfNeeded_0 ((this DbInitInfo))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (JR.lexicalField this 'f_hasRead))
                (progn
                (setf (JR.lexicalField this 'f_hasRead) t)
                (jm_load_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADERERROR))
                (progn
                (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "updateIfNeeded" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this DbInitInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
            (progn
            (PreLogUtil.jm_put_3 (JR.concat "Name: " (JR.superCall (quote DbConnectionInfo) (function jm_getName_0) this)) this "getName")))
        (cl-return-from jreturn (JR.superCall (quote DbConnectionInfo) (function jm_getName_0) this)))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this DbInitInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRELOADER))
            (progn
            (PreLogUtil.jm_put_3 (JR.concat "Name: " (JR.str (JR.superCall (quote DbConnectionInfo) (function jm_getUserName_0) this))) this "getUserName")))
        (cl-return-from jreturn (JR.superCall (quote DbConnectionInfo) (function jm_getUserName_0) this)))))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this DbInitInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (cl-return-from jreturn (JR.superCall (quote DbConnectionInfo) (function jm_getPassword_0) this)))))

    
(unless (fboundp 'jm_getSchema_0) (cl-defgeneric jm_getSchema_0 (this)))
(cl-defmethod jm_getSchema_0 ((this DbInitInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (cl-return-from jreturn (JR.superCall (quote DbConnectionInfo) (function jm_getSchema_0) this)))))

    
(unless (fboundp 'jm_getServer_0) (cl-defgeneric jm_getServer_0 (this)))
(cl-defmethod jm_getServer_0 ((this DbInitInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (cl-return-from jreturn (JR.superCall (quote DbConnectionInfo) (function jm_getServer_0) this)))))

    
(unless (fboundp 'jm_getPort_0) (cl-defgeneric jm_getPort_0 (this)))
(cl-defmethod jm_getPort_0 ((this DbInitInfo))
  (let ()
    (cl-block jreturn
        (jm_updateIfNeeded_0 this)
        (cl-return-from jreturn (JR.superCall (quote DbConnectionInfo) (function jm_getPort_0) this)))))
(JR.inheritStatics "DbInitInfo" "DbConnectionInfo")


(JR.classPackage "DbInitInfo" "org.allbinary.business.init.db")

