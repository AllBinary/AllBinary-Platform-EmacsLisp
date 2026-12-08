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
;;;; package tags.transform.info

(defclass TransformInfoTag (ModifyTag)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_storeName :initform nil)
   (f_objectFile :initform nil)
   (f_anyType :initform nil)
   (f_objectConfigFile :initform nil)
   (f_objectConfig :initform nil)
   (f_templateFile :initform nil)
   (f_template :initform nil)
   (f_dataFile :initform nil)
   (f_data :initform nil)
   (f_type :initform nil)))

    
(defun TransformInfoTag.jnew_0 ()
  (let ((this (make-instance 'TransformInfoTag)))
    (TransformInfoTag.jinit_0 this)
    this))

(defun TransformInfoTag.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ModifyTag" 1 this (TransformInfoRequestHelperFactory.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
     nil)))
  this)

    
(defun TransformInfoTag.jnew_1 (l_tagHelperFactoryInterface)
  (let ((this (make-instance 'TransformInfoTag)))
    (TransformInfoTag.jinit_1 this l_tagHelperFactoryInterface)
    this))

(defun TransformInfoTag.jinit_1 (this l_tagHelperFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ModifyTag" 1 this l_tagHelperFactoryInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
     nil)))
  this)

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_storeName)))))

    
(unless (fboundp 'jm_setObjectFile_1) (cl-defgeneric jm_setObjectFile_1 (this p1)))
(cl-defmethod jm_setObjectFile_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_objectFile) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (TransformInfoData.jm_getInstance_0) 'f_OBJECTFILENAME) (JR.lexicalField this 'f_objectFile)))))

    
(unless (fboundp 'jm_setObject_1) (cl-defgeneric jm_setObject_1 (this p1)))
(cl-defmethod jm_setObject_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_anyType) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (TransformInfoData.jm_getInstance_0) 'f_OBJECT) (JR.lexicalField this 'f_anyType)))))

    
(unless (fboundp 'jm_setTemplateFile_1) (cl-defgeneric jm_setTemplateFile_1 (this p1)))
(cl-defmethod jm_setTemplateFile_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_templateFile) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (TransformInfoData.jm_getInstance_0) 'f_TEMPLATEFILENAME) (JR.lexicalField this 'f_templateFile)))))

    
(unless (fboundp 'jm_setTemplate_1) (cl-defgeneric jm_setTemplate_1 (this p1)))
(cl-defmethod jm_setTemplate_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_template) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (TransformInfoData.jm_getInstance_0) 'f_TEMPLATE) (JR.lexicalField this 'f_template)))))

    
(unless (fboundp 'jm_setDataFile_1) (cl-defgeneric jm_setDataFile_1 (this p1)))
(cl-defmethod jm_setDataFile_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dataFile) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (TransformInfoData.jm_getInstance_0) 'f_DATAFILENAME) (JR.lexicalField this 'f_dataFile)))))

    
(unless (fboundp 'jm_setData_1) (cl-defgeneric jm_setData_1 (this p1)))
(cl-defmethod jm_setData_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_data) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (TransformInfoData.jm_getInstance_0) 'f_DATA) (JR.lexicalField this 'f_data)))))

    
(unless (fboundp 'jm_setObjectConfigFile_1) (cl-defgeneric jm_setObjectConfigFile_1 (this p1)))
(cl-defmethod jm_setObjectConfigFile_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_objectConfigFile) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (TransformInfoData.jm_getInstance_0) 'f_OBJECTCONFIGFILENAME) (JR.lexicalField this 'f_objectConfigFile)))))

    
(unless (fboundp 'jm_setObjectConfig_1) (cl-defgeneric jm_setObjectConfig_1 (this p1)))
(cl-defmethod jm_setObjectConfig_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_objectConfig) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (TransformInfoData.jm_getInstance_0) 'f_OBJECTCONFIG) (JR.lexicalField this 'f_objectConfig)))))

    
(unless (fboundp 'jm_setType_1) (cl-defgeneric jm_setType_1 (this p1)))
(cl-defmethod jm_setType_1 ((this TransformInfoTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_type) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (OutputTypeData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_type))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "TransformInfoTag type set: " (JR.lexicalField this 'f_type)) this "setType"))))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this TransformInfoTag))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getObjectFile_0) (cl-defgeneric jm_getObjectFile_0 (this)))
(cl-defmethod jm_getObjectFile_0 ((this TransformInfoTag))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_objectFile)))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this TransformInfoTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (JR.superCall (quote ModifyTag) (function jm_doStartTag_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (ModifyTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "TransformInfoTag" "ModifyTag")


(JR.classPackage "TransformInfoTag" "tags.transform.info")

