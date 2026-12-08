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
;;;; package org.allbinary.logic.visual.transform

(defclass BasicTransformer (AbTransformer)
  ((f_logUtil :initform nil)
   (f_streamUtil :initform nil)
   (f_abeClientInformation :initform nil)))

    
(defun BasicTransformer.jnew_2 (l_abeClientInformation l_transformInfoInterface)
  (let ((this (make-instance 'BasicTransformer)))
    (BasicTransformer.jinit_2 this l_abeClientInformation l_transformInfoInterface)
    this))

(defun BasicTransformer.jinit_2 (this l_abeClientInformation l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbTransformer" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_streamUtil) (StreamUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)
        (jm_setTemplateAsInputStream_0 this)))
  this)

    
(unless (fboundp 'jm_setEncryptedTemplateFileAsInputStream_1) (cl-defgeneric jm_setEncryptedTemplateFileAsInputStream_1 (this p1)))
(cl-defmethod jm_setEncryptedTemplateFileAsInputStream_1 ((this BasicTransformer) l_file)
  (let (l_outputStream l_inputStream l_abCrypt l_decrypted l_stringBuffer)
    (cl-block jreturn
        (setf l_outputStream nil)
        (setf l_inputStream nil)
        (unwind-protect (condition-case jcaught (progn
            (setf l_outputStream (ByteArrayOutputStream.jnew_0))
            (setf l_inputStream (AbFileInputStream.jm_createFromAbFile_1 l_file))
            (setf l_outputStream (jm_get_3 (JR.lexicalField this 'f_streamUtil) l_inputStream l_outputStream (JR.tagArray "B" (JR.newArray 0 16384))))
            (setf l_abCrypt (AbCrypt.jnew_2 (KeySpecFactory.jstatic_DESEDE) (jm_getKey_2 (AbKeys.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (jm_getAbsolutePath_0 l_file))))
            (setf l_decrypted (jm_decrypt_1 l_abCrypt (jm_toByteArray_0 l_outputStream)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "Decrypted Template: \\n") (JR.str (JR.newString l_decrypted))) this "setEncryptedTemplateFileAsInputStream(file)")))
            (jm_setInputStream_1 this (ByteArrayInputStream.jnew_1 l_decrypted))
            (jm_setURIResolver_1 this (BasicUriResolver.jnew_1 (slot-value (TransformInfoTemplateData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Failed to get Encrypted File: ")
                (jm_append_1 l_stringBuffer (jm_getPath_0 l_file))
                (jm_append_1 l_stringBuffer (JR.unescape " \\nName:"))
                (jm_append_1 l_stringBuffer (jm_getName_0 l_file))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "setEncryptedTemplateFileAsInputStream()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 (JR.lexicalField this 'f_streamUtil) l_outputStream)
            (jm_close_1 (JR.lexicalField this 'f_streamUtil) l_inputStream))))))

    
(unless (fboundp 'jm_setEncryptedTemplateAsInputStream_0) (cl-defgeneric jm_setEncryptedTemplateAsInputStream_0 (this)))
(cl-defmethod jm_setEncryptedTemplateAsInputStream_0 ((this BasicTransformer))
  (let (l_outputStream l_inputStream l_abCrypt l_decrypted)
    (cl-block jreturn
        (setf l_outputStream nil)
        (setf l_inputStream nil)
        (unwind-protect (condition-case jcaught (progn
            (setf l_outputStream (ByteArrayOutputStream.jnew_0))
            (setf l_inputStream (ByteArrayInputStream.jnew_1 (jm_getBytes_0 (jm_getTemplate_0 (jm_getTransformInfoInterface_0 this)))))
            (setf l_outputStream (jm_get_3 (JR.lexicalField this 'f_streamUtil) l_inputStream l_outputStream (JR.tagArray "B" (JR.newArray 0 16384))))
            (setf l_abCrypt (AbCrypt.jnew_2 (KeySpecFactory.jstatic_DESEDE) (jm_getKey_2 (AbKeys.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (jm_getName_0 (jm_getTransformInfoInterface_0 this)))))
            (setf l_decrypted (jm_decrypt_1 l_abCrypt (jm_toByteArray_0 l_outputStream)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "Decrypted Template: \\n") (jm_toString_0 l_decrypted)) this "setEncryptedTemplateAsInputStream()")))
            (jm_setInputStream_1 this (ByteArrayInputStream.jnew_1 l_decrypted))
            (jm_setURIResolver_1 this (BasicUriResolver.jnew_1 (slot-value (TransformInfoTemplateData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Failed to set with template: " (JR.str (jm_getTemplateFilePath_0 (jm_getTransformInfoInterface_0 this)))) this "setEncryptedTemplateFileAsInputStream()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 (JR.lexicalField this 'f_streamUtil) l_outputStream)
            (jm_close_1 (JR.lexicalField this 'f_streamUtil) l_inputStream))))))

    
(unless (fboundp 'jm_setTemplateAsInputStream_0) (cl-defgeneric jm_setTemplateAsInputStream_0 (this)))
(cl-defmethod jm_setTemplateAsInputStream_0 ((this BasicTransformer))
  (let (l_inputStream l_outputStream l_transformInfoTemplateData l_pathUtil l_extension l_filePath l_stringBuffer l_file l_encFile)
    (cl-block jreturn
        (setf l_inputStream nil)
        (setf l_outputStream nil)
        (unwind-protect (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_log_0 (jm_getTransformInfoInterface_0 this)) this "setTemplateAsInputStream()")))
            (setf l_transformInfoTemplateData (TransformInfoTemplateData.jm_getInstance_0))
            (setf l_pathUtil (PathUtil.jm_getInstance_0))
            (if (not (null (jm_getTemplateFilePath_0 (jm_getTransformInfoInterface_0 this))))
                (progn
                (setf l_extension (jm_getExtensionWithAbPath_1 l_pathUtil (jm_getTemplateFilePath_0 (jm_getTransformInfoInterface_0 this))))
                (setf l_filePath (jm_getWithoutExtensionWithAbPath_1 l_pathUtil (jm_getTemplateFilePath_0 (jm_getTransformInfoInterface_0 this))))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_log_0 (jm_getTransformInfoInterface_0 this)) this "setTemplateAsInputStream()")))
                (if (= (JR.compareTo l_extension (slot-value l_transformInfoTemplateData 'f_UNCRYPTED_EXTENSION)) 0)
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer l_filePath)
                    (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP))
                    (jm_append_1 l_stringBuffer (slot-value l_transformInfoTemplateData 'f_ENCRYPTED_EXTENSION))
                    (setf l_encFile (AbFile.jm_createAbFile_1 (jm_toString_0 l_stringBuffer)))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_log_0 (jm_getTransformInfoInterface_0 this)) this "setTemplateAsInputStream()")))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                        (progn
                        (setf l_stringBuffer (StringMaker.jnew_0))
                        (jm_append_1 l_stringBuffer "Encrypted Template File isFile=")
                        (jm_appendboolean_1 l_stringBuffer (jm_isFile_0 l_encFile))
                        (jm_append_1 l_stringBuffer (JR.unescape "\\nEncTemplateFilePath: "))
                        (jm_append_1 l_stringBuffer (jm_getPath_0 l_encFile))
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "setTemplateAsInputStream()")))
                    (if (jm_isFile_0 l_encFile)
                        (progn
                        (jm_setEncryptedTemplateFileAsInputStream_1 this l_encFile)
                        (cl-return-from jreturn))
                        (progn
                        (setf l_file (AbFile.jm_createAbFileFromAbPath_1 (jm_getTemplateFilePath_0 (jm_getTransformInfoInterface_0 this))))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                            (progn
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_log_0 (jm_getTransformInfoInterface_0 this)) this "setTemplateAsInputStream()")))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                            (progn
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Template File isFile=" (JR.boolean (jm_isFile_0 l_file))) this "setTemplateAsInputStream()")))
                        (if (jm_isFile_0 l_file)
                            (progn
                            (setf l_inputStream (AbFileInputStream.jm_createFromAbFile_1 l_file))
                            (setf l_outputStream (ByteArrayOutputStream.jnew_0))
                            (setf l_outputStream (jm_get_3 (JR.lexicalField this 'f_streamUtil) l_inputStream l_outputStream (JR.tagArray "B" (JR.newArray 0 16384))))
                            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Template: " (jm_toString_0 l_outputStream)) this "getTemplateAsInputStream()")))
                            (jm_setInputStream_1 this (ByteArrayInputStream.jnew_1 (jm_toByteArray_0 l_outputStream)))
                            (jm_setURIResolver_1 this (BasicUriResolver.jnew_1 (slot-value l_transformInfoTemplateData 'f_UNCRYPTED_EXTENSION)))
                            (cl-return-from jreturn))))))
                    (if (= (JR.compareTo l_extension (slot-value l_transformInfoTemplateData 'f_ENCRYPTED_EXTENSION)) 0)
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer l_filePath)
                    (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP))
                    (jm_append_1 l_stringBuffer (slot-value l_transformInfoTemplateData 'f_ENCRYPTED_EXTENSION))
                    (setf l_file (AbFile.jm_createAbFile_1 (jm_toString_0 l_stringBuffer)))
                    (if (jm_isFile_0 l_file)
                        (progn
                        (jm_setEncryptedTemplateFileAsInputStream_1 this l_file))))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "View Template File Type Is Not Recognized: " (JR.str (jm_getTemplateFilePath_0 (jm_getTransformInfoInterface_0 this))))))))))
                (progn
                (jm_setEncryptedTemplateAsInputStream_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to get Template Data" this "setTemplateAsInputStream()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 (JR.lexicalField this 'f_streamUtil) l_outputStream)
            (jm_close_1 (JR.lexicalField this 'f_streamUtil) l_inputStream)))
        (JR.throw (JR.newException "Exception" "Error setTemplateAsInputStream()")))))
(JR.inheritStatics "BasicTransformer" "AbTransformer")


(JR.classPackage "BasicTransformer" "org.allbinary.logic.visual.transform")

