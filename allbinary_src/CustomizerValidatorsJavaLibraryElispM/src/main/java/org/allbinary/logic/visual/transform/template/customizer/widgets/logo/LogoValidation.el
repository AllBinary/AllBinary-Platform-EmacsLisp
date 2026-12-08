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
;;;; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

(defclass LogoValidation (Validation)
  ((f_logUtil :initform nil)
   (f_logoFileItem :initform nil)
   (f_logoAbPath :initform nil)
   (f_logoFile :initform nil)
   (f_isFile :initform nil)))

(JR.registerInterfaces (quote LogoValidation) (quote (DomNodeInterface )))

    
(defun LogoValidation.jnew_0 ()
  (let ((this (make-instance 'LogoValidation)))
    (LogoValidation.jinit_0 this)
    this))

(defun LogoValidation.jinit_0 (this)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isFile) nil)
        (setf (JR.lexicalField this 'f_logoAbPath) nil)
        (setf (JR.lexicalField this 'f_logoFile) nil)))
  this)

    
(defun LogoValidation.jnew_1 (l_node)
  (let ((this (make-instance 'LogoValidation)))
    (LogoValidation.jinit_1 this l_node)
    this))

(defun LogoValidation.jinit_1 (this l_node)
  (JR.overload (list
    (list (function LogoValidation.jinit_1__1) (list "?" "L:Node"))
    (list (function LogoValidation.jinit_1__2) (list "?" "L:HashMap"))) this l_node))

(defun LogoValidation.jinit_1__1 (this l_node)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isFile) nil)
        (setf (JR.lexicalField this 'f_logoAbPath) (AbPath.jnew_2 (jm_getNodeValue_0 (DomSearchHelper.jm_getNode_2 (slot-value (LogoData.jm_getInstance_0) 'f_IMAGEPATH) (jm_getChildNodes_0 l_node))) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf (JR.lexicalField this 'f_logoFile) (jm_getNodeValue_0 (DomSearchHelper.jm_getNode_2 (slot-value (LogoData.jm_getInstance_0) 'f_IMAGEFILENAME) (jm_getChildNodes_0 l_node))))))
  this)

    
(defun LogoValidation.jinit_1__2 (this l_hashMap)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isFile) t)
        (jm_getFormData_1 this l_hashMap)))
  this)

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this LogoValidation) l_hashMap)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_logoFileItem) (jm_get_1 l_hashMap (slot-value (LogoData.jm_getInstance_0) 'f_IMAGE)))
        (setf (JR.lexicalField this 'f_logoAbPath) (AbPath.jnew_2 (jm_get_1 l_hashMap (slot-value (LogoData.jm_getInstance_0) 'f_IMAGEPATH)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (if (not (null (JR.lexicalField this 'f_logoFileItem)))
            (progn
            (setf (JR.lexicalField this 'f_logoFile) (jm_generateFileName_1 (HttpRequestUtil.jm_getInstance_0) (jm_getName_0 (JR.lexicalField this 'f_logoFileItem))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "HashMap: ")
            (jm_append_1 l_stringBuffer (jm_toString_0 l_hashMap))
            (jm_append_1 l_stringBuffer (JR.unescape "\\nLogoFileName: "))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_logoFile))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "getFormData()"))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this LogoValidation))
  (let (l_valid l_fileData)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valid t)
            (setf l_fileData (FileData.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "LogoValidation" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) (jm_toString_0 (JR.lexicalField this 'f_logoAbPath)) 0 512))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "logoPath is invalid: " (jm_toString_0 (JR.lexicalField this 'f_logoAbPath))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_logoFile) (slot-value l_fileData 'f_MINLEN) (slot-value l_fileData 'f_MAXLEN)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "logoFile is invalid: " (JR.lexicalField this 'f_logoFile)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (if (JR.lexicalField this 'f_isFile)
                (progn
                (if (null (JR.lexicalField this 'f_logoFileItem))
                    (progn
                    (cl-return-from jreturn nil)))
                (if (or (> (jm_getSize_0 (JR.lexicalField this 'f_logoFileItem)) (slot-value l_fileData 'f_MAXIMAGEFILESIZE)) (< (jm_getSize_0 (JR.lexicalField this 'f_logoFileItem)) (slot-value l_fileData 'f_MINIMAGEFILESIZE)))
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Image File Is Not The Right Size. " (JR.str (slot-value l_fileData 'f_MINIMAGEFILESIZE))) "< > ") (JR.str (slot-value l_fileData 'f_MAXIMAGEFILESIZE))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                    (cl-return-from jreturn nil)))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Logo Validation: " (JR.str l_valid)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this LogoValidation))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Logo is not valid.")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this LogoValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this LogoValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this LogoValidation))
  (let (l_stringUtil l_hashMap)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (slot-value (LogoData.jm_getInstance_0) 'f_IMAGE) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (if (not (null (JR.lexicalField this 'f_logoFile)))
            (progn
            (jm_put_2 l_hashMap (slot-value (LogoData.jm_getInstance_0) 'f_IMAGEPATH) (jm_toString_0 (JR.lexicalField this 'f_logoAbPath)))
            (jm_put_2 l_hashMap (slot-value (LogoData.jm_getInstance_0) 'f_IMAGEFILENAME) (JR.lexicalField this 'f_logoFile)))
            (progn
            (jm_put_2 l_hashMap (slot-value (LogoData.jm_getInstance_0) 'f_IMAGEPATH) nil)
            (jm_put_2 l_hashMap (slot-value (LogoData.jm_getInstance_0) 'f_IMAGEFILENAME) (JR.lexicalField this 'f_logoFile))))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this LogoValidation) l_document)
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 this))
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (LogoData.jm_getInstance_0) 'f_NAME) l_hashMap)))))

    
(unless (fboundp 'jm_processLogoFile_0) (cl-defgeneric jm_processLogoFile_0 (this)))
(cl-defmethod jm_processLogoFile_0 ((this LogoValidation))
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Processing logoFile: ")
            (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_logoAbPath)))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_logoFile))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "processLogoFile()")))
        (jm_saveFiles_1 (LogoImageFileUtil.jnew_2 (JR.lexicalField this 'f_logoAbPath) (JR.lexicalField this 'f_logoFile)) (JR.lexicalField this 'f_logoFileItem)))))
(JR.inheritStatics "LogoValidation" "Validation")
(JR.inheritStatics "LogoValidation" "DomNodeInterface")


(JR.classPackage "LogoValidation" "org.allbinary.logic.visual.transform.template.customizer.widgets.logo")

