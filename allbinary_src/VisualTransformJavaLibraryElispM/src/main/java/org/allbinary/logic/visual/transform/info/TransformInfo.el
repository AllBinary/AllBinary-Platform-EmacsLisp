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
;;;; package org.allbinary.logic.visual.transform.info

(defclass TransformInfo (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_abeClientInformation :initform nil)
   (f_isChild :initform nil)
   (f_name :initform nil)
   (f_storeName :initform nil)
   (f_objectFileName :initform nil)
   (f_anyType :initform nil)
   (f_objectConfigFileName :initform nil)
   (f_objectConfigInterface :initform nil)
   (f_template :initform nil)
   (f_templateFileName :initform nil)
   (f_dataFileName :initform nil)
   (f_data :initform nil)))

(JR.registerInterfaces (quote TransformInfo) (quote (TransformInfoInterface )))

    
(defun TransformInfo.jnew_0 ()
  (let ((this (make-instance 'TransformInfo)))
    (TransformInfo.jinit_0 this)
    this))

(defun TransformInfo.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    (setf (slot-value this 'f_isChild) nil)
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_data) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun TransformInfo.jnew_1 (l_name)
  (let ((this (make-instance 'TransformInfo)))
    (TransformInfo.jinit_1 this l_name)
    this))

(defun TransformInfo.jinit_1 (this l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    (setf (slot-value this 'f_isChild) nil)
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_data) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)))
  this)

    
(defun TransformInfo.jnew_5 (l_name l_objectFileName l_objectConfigFileName l_templateFileName l_dataFileName)
  (let ((this (make-instance 'TransformInfo)))
    (TransformInfo.jinit_5 this l_name l_objectFileName l_objectConfigFileName l_templateFileName l_dataFileName)
    this))

(defun TransformInfo.jinit_5 (this l_name l_objectFileName l_objectConfigFileName l_templateFileName l_dataFileName)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    (setf (slot-value this 'f_isChild) nil)
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_data) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)
        (jm_setObjectFile_1 this l_objectFileName)
        (jm_setObjectConfigFile_1 this l_objectConfigFileName)
        (jm_setTemplateFile_1 this l_templateFileName)
        (jm_setDataFile_1 this l_dataFileName)))
  this)

    
(unless (fboundp 'jm_override_1) (cl-defgeneric jm_override_1 (this p1)))
(cl-defmethod jm_override_1 ((this TransformInfo) l_hashMap)
  (let (l_transformInfoData l_stringValidationUtil l_aName l_stringBuffer l_aStoreName l_aObjectFileName l_fileAbPath l_aObject l_fileDataString l_objectConfigFileName l_type l_aTemplateFileName l_aTemplate l_aDataFileName l_aData)
    (cl-block jreturn
        (setf l_transformInfoData (TransformInfoData.jm_getInstance_0))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (setf l_aName (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_NAME)))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_aName))
            (progn
            (setf (JR.lexicalField this 'f_name) l_aName)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "TransformInfo properties overridden for: ")
            (jm_append_1 l_stringBuffer (jm_getName_0 this))
            (jm_append_1 l_stringBuffer (JR.unescape "\\n properties: "))
            (jm_append_1 l_stringBuffer (jm_toString_0 l_hashMap))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "override(HashMap hashMap)")))
        (setf l_aStoreName (jm_get_1 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_aStoreName))
            (progn
            (setf (JR.lexicalField this 'f_storeName) l_aStoreName)))
        (setf l_aObjectFileName (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECTFILENAME)))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_aObjectFileName))
            (progn
            (setf (JR.lexicalField this 'f_objectFileName) l_aObjectFileName)))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
        (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_storeName))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf l_fileAbPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf l_aObject (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECT)))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_aObject))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "TransformInfo override view Object for: " (jm_getName_0 this)) this "override(HashMap hashMap)")))
            (setf l_fileDataString (jm_get_1 (CryptFileReader.jnew_2 (slot-value (TransformInfoObjectData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (TransformInfoObjectData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)) (AbPath.jnew_2 (jm_toString_0 l_fileAbPath) l_aObject)))
            (if (not (null l_fileDataString))
                (progn
                (setf (JR.lexicalField this 'f_anyType) l_fileDataString)))))
        (if (not (jm_isEmpty_1 l_stringValidationUtil (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECTCONFIG))))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "TransformInfo override ObjectConfig for: " (jm_getName_0 this)) this "override(HashMap hashMap)")))
            (jm_setObjectConfig_1 this (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECTCONFIG)))))
        (setf l_objectConfigFileName (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECTCONFIGFILENAME)))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_objectConfigFileName))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "TransformInfo override ObjectConfig File for: " (jm_getName_0 this)) this "override(HashMap hashMap)")))
            (jm_setObjectConfigFile_1 this l_objectConfigFileName)))
        (setf l_type (jm_get_1 l_hashMap (slot-value (OutputTypeData.jm_getInstance_0) 'f_NAME)))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_type))
            (progn
            (if (null (jm_getObjectConfigInterface_0 this))
                (progn
                (jm_setObjectConfigInterface_1 this (TransformInfoObjectConfig.jnew_1 this))))
            (jm_setOutputTypeName_1 (jm_getObjectConfigInterface_0 this) l_type)))
        (setf l_aTemplateFileName (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_TEMPLATEFILENAME)))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_aTemplateFileName))
            (progn
            (setf (JR.lexicalField this 'f_templateFileName) l_aTemplateFileName)))
        (setf l_aTemplate (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_TEMPLATE)))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_aTemplate))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "TransformInfo override Template for: " (jm_getName_0 this)) this "override(HashMap hashMap)")))
            (setf l_fileDataString (jm_get_1 (CryptFileReader.jnew_2 (slot-value (TransformInfoTemplateData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (TransformInfoTemplateData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)) (AbPath.jnew_2 (jm_toString_0 l_fileAbPath) l_aTemplate)))
            (if (not (jm_isEmpty_1 l_stringValidationUtil l_fileDataString))
                (progn
                (setf (JR.lexicalField this 'f_template) l_fileDataString)))))
        (setf l_aDataFileName (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_DATAFILENAME)))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_aDataFileName))
            (progn
            (setf (JR.lexicalField this 'f_dataFileName) l_aDataFileName)))
        (setf l_aData (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_DATA)))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_aData))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "TransformInfo override Data for: " (jm_getName_0 this)) this "override(HashMap hashMap)")))
            (setf l_fileDataString (jm_get_1 (CryptFileReader.jnew_2 (slot-value (TransformInfoDataData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (TransformInfoDataData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)) (AbPath.jnew_2 (jm_toString_0 l_fileAbPath) l_aData)))
            (if (not (jm_isEmpty_1 l_stringValidationUtil l_fileDataString))
                (progn
                (setf (JR.lexicalField this 'f_data) l_fileDataString)))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Name: ")
            (jm_append_1 l_stringBuffer l_aName)
            (jm_append_1 l_stringBuffer (JR.unescape "\\nTemp Object File: "))
            (jm_append_1 l_stringBuffer l_aObject)
            (jm_append_1 l_stringBuffer (JR.unescape "\\nTemp Object Config File: "))
            (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getObjectConfigFilePath_0 this)))
            (jm_append_1 l_stringBuffer (JR.unescape "\\nTemp Template File: "))
            (jm_append_1 l_stringBuffer l_aTemplate)
            (jm_append_1 l_stringBuffer (JR.unescape "\\nTemp Data File: "))
            (jm_append_1 l_stringBuffer l_aData)
            (jm_append_1 l_stringBuffer (JR.unescape "\\nStore Name: "))
            (jm_append_1 l_stringBuffer l_aStoreName)
            (jm_append_1 l_stringBuffer (JR.unescape "\\nObjectFile: "))
            (jm_append_1 l_stringBuffer (jm_getObjectFile_0 this))
            (jm_append_1 l_stringBuffer "->TransformInfo")
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "TransformInfoInterface(HashMap)")))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_log_0 this) this "override"))))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this TransformInfo))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Name: ")
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_name))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nObject File: "))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_objectFileName))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nObject Config File Path: "))
        (jm_append_1 l_stringBuffer (jm_getObjectConfigFile_0 this))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nTemplate File: "))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_templateFileName))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nData File: "))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_dataFileName))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nStore Name: "))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_storeName))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (jm_getObjectFile_0 this))
        (jm_append_1 l_stringBuffer "->TransformInfo")
        (jm_append_1 l_stringBuffer "TransformInfoInterface(HashMap)")
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this TransformInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value))))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this TransformInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_value))))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeName)))))

    
(unless (fboundp 'jm_setObject_1) (cl-defgeneric jm_setObject_1 (this p1)))
(cl-defmethod jm_setObject_1 ((this TransformInfo) l_anyType)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_anyType) l_anyType))))

    
(unless (fboundp 'jm_setObjectFile_1) (cl-defgeneric jm_setObjectFile_1 (this p1)))
(cl-defmethod jm_setObjectFile_1 ((this TransformInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_objectFileName) l_value))))

    
(unless (fboundp 'jm_setTemplate_1) (cl-defgeneric jm_setTemplate_1 (this p1)))
(cl-defmethod jm_setTemplate_1 ((this TransformInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_template) l_value))))

    
(unless (fboundp 'jm_setTemplateFile_1) (cl-defgeneric jm_setTemplateFile_1 (this p1)))
(cl-defmethod jm_setTemplateFile_1 ((this TransformInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_templateFileName) l_value))))

    
(unless (fboundp 'jm_setObjectConfigFileName_1) (cl-defgeneric jm_setObjectConfigFileName_1 (this p1)))
(cl-defmethod jm_setObjectConfigFileName_1 ((this TransformInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_objectConfigFileName) l_value))))

    
(unless (fboundp 'jm_setObjectConfigFile_1) (cl-defgeneric jm_setObjectConfigFile_1 (this p1)))
(cl-defmethod jm_setObjectConfigFile_1 ((this TransformInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_objectConfigFileName) l_value)
        (jm_setObjectConfigInterface_1 this (jm_getInstance_3 (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) this (jm_getObjectConfigFilePath_0 this))))))

    
(unless (fboundp 'jm_setObjectConfig_1) (cl-defgeneric jm_setObjectConfig_1 (this p1)))
(cl-defmethod jm_setObjectConfig_1 ((this TransformInfo) l_value)
  (let (l_document)
    (cl-block jreturn
        (setf l_document (DomDocumentHelper.jm_create_1 l_value))
        (jm_setObjectConfigInterface_1 this (jm_getInstance_3 (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) this l_document)))))

    
(unless (fboundp 'jm_setDataFile_1) (cl-defgeneric jm_setDataFile_1 (this p1)))
(cl-defmethod jm_setDataFile_1 ((this TransformInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dataFileName) l_value))))

    
(unless (fboundp 'jm_setData_1) (cl-defgeneric jm_setData_1 (this p1)))
(cl-defmethod jm_setData_1 ((this TransformInfo) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_data) l_value))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getObject_0) (cl-defgeneric jm_getObject_0 (this)))
(cl-defmethod jm_getObject_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_anyType)))))

    
(unless (fboundp 'jm_getObjectFile_0) (cl-defgeneric jm_getObjectFile_0 (this)))
(cl-defmethod jm_getObjectFile_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_objectFileName)))))

    
(unless (fboundp 'jm_getTemplate_0) (cl-defgeneric jm_getTemplate_0 (this)))
(cl-defmethod jm_getTemplate_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_template)))))

    
(unless (fboundp 'jm_getTemplateFile_0) (cl-defgeneric jm_getTemplateFile_0 (this)))
(cl-defmethod jm_getTemplateFile_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_templateFileName)))))

    
(unless (fboundp 'jm_getTemplateFilePath_0) (cl-defgeneric jm_getTemplateFilePath_0 (this)))
(cl-defmethod jm_getTemplateFilePath_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFilePath.jnew_1 (jm_getTemplateFile_0 this))))))

    
(unless (fboundp 'jm_getObjectConfigFilePath_0) (cl-defgeneric jm_getObjectConfigFilePath_0 (this)))
(cl-defmethod jm_getObjectConfigFilePath_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFilePath.jnew_1 (jm_getObjectConfigFile_0 this))))))

    
(unless (fboundp 'jm_getDataFilePath_0) (cl-defgeneric jm_getDataFilePath_0 (this)))
(cl-defmethod jm_getDataFilePath_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFilePath.jnew_1 (jm_getDataFile_0 this))))))

    
(unless (fboundp 'jm_getObjectConfigFile_0) (cl-defgeneric jm_getObjectConfigFile_0 (this)))
(cl-defmethod jm_getObjectConfigFile_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_objectConfigFileName)))))

    
(unless (fboundp 'jm_getData_0) (cl-defgeneric jm_getData_0 (this)))
(cl-defmethod jm_getData_0 ((this TransformInfo))
  (let (l_stringValidationUtil l_dataFileString l_fileData l_stringBuffer)
    (cl-block jreturn
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (setf l_dataFileString (jm_getDataFile_0 this))
        (if (not (jm_isEmpty_1 l_stringValidationUtil l_dataFileString))
            (progn
            (condition-case jcaught (progn
                (setf l_fileData (jm_get_1 (CryptFileReader.jnew_2 (slot-value (TransformInfoDataData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (TransformInfoDataData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)) (jm_getDataFilePath_0 this)))
                (if (not (jm_isEmpty_1 l_stringValidationUtil (JR.lexicalField this 'f_data)))
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Data File overriding existing data: " (JR.str (jm_getDataFilePath_0 this))) this "getData()")))))
                (setf (JR.lexicalField this 'f_data) l_fileData)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                    (progn
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Could Not Load Data from: " (JR.str (jm_getDataFile_0 this))) this "getData()" l_e))))) (t (signal (car jcaught) (cdr jcaught))))))))
        (condition-case jcaught (progn
            (if (not (jm_isEmpty_1 l_stringValidationUtil (JR.lexicalField this 'f_data)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Data: " (XmlDocumentHelper.jm_toString_1 (DomDocumentHelper.jm_create_1 (JR.lexicalField this 'f_data)))) this "getData()"))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "Name: ")
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_name))
                    (jm_append_1 l_stringBuffer (JR.unescape "\\nEmpty Data For: "))
                    (jm_append_1 l_stringBuffer l_dataFileString)
                    (jm_append_1 l_stringBuffer (JR.unescape "\\nPath: "))
                    (jm_append_1 l_stringBuffer (jm_toFileSystemString_0 (jm_getDataFilePath_0 this)))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "getData()")))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Could Not Preview Data: " (JR.lexicalField this 'f_data)) this "getData()" l_e))))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_data)))))

    
(unless (fboundp 'jm_getDataDocument_0) (cl-defgeneric jm_getDataDocument_0 (this)))
(cl-defmethod jm_getDataDocument_0 ((this TransformInfo))
  (let (l_localData l_stringValidationUtil l_document)
    (cl-block jreturn
        (setf l_localData (jm_getData_0 this))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (jm_isEmpty_1 l_stringValidationUtil l_localData)
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "No Data So Creating New Document" this "getDataDocument()")))
            (cl-return-from jreturn (DomDocumentHelper.jm_create_0)))
            (progn
            (setf l_document (DomDocumentHelper.jm_create_1 l_localData))
            (cl-return-from jreturn l_document))))))

    
(unless (fboundp 'jm_getDataFile_0) (cl-defgeneric jm_getDataFile_0 (this)))
(cl-defmethod jm_getDataFile_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dataFileName)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this TransformInfo))
  (let (l_transformInfoData l_hashMap l_calendar l_time)
    (cl-block jreturn
        (setf l_transformInfoData (TransformInfoData.jm_getInstance_0))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_NAME) (JR.lexicalField this 'f_name))
        (jm_put_2 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_storeName))
        (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_OBJECTFILENAME) (JR.lexicalField this 'f_objectFileName))
        (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_OBJECT) (JR.lexicalField this 'f_anyType))
        (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_OBJECTCONFIGFILENAME) (jm_getObjectConfigFile_0 this))
        (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_OBJECTCONFIG) (Encoder.jm_encode_1 (JR.getBytes (jm_toString_0 (jm_getObjectConfigInterface_0 this)))))
        (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_TEMPLATEFILENAME) (JR.lexicalField this 'f_templateFileName))
        (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_TEMPLATE) (JR.lexicalField this 'f_template))
        (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_DATAFILENAME) (JR.lexicalField this 'f_dataFileName))
        (jm_put_2 l_hashMap (slot-value l_transformInfoData 'f_DATA) (Encoder.jm_encode_1 (JR.getBytes (JR.lexicalField this 'f_data))))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_time)
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this TransformInfo))
  (let (l_vector l_calendar l_time)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector (JR.lexicalField this 'f_name))
        (jm_add_1 l_vector (JR.lexicalField this 'f_storeName))
        (jm_add_1 l_vector (JR.lexicalField this 'f_objectFileName))
        (jm_add_1 l_vector (JR.lexicalField this 'f_anyType))
        (jm_add_1 l_vector (jm_getObjectConfigFile_0 this))
        (jm_add_1 l_vector (Encoder.jm_encode_1 (JR.getBytes (jm_toString_0 (jm_getObjectConfigInterface_0 this)))))
        (jm_add_1 l_vector (JR.lexicalField this 'f_templateFileName))
        (jm_add_1 l_vector (JR.lexicalField this 'f_template))
        (jm_add_1 l_vector (JR.lexicalField this 'f_dataFileName))
        (jm_add_1 l_vector (Encoder.jm_encode_1 (JR.getBytes (JR.lexicalField this 'f_data))))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_add_1 l_vector l_time)
        (jm_add_1 l_vector l_time)
        (cl-return-from jreturn l_vector))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 this)))))

    
(unless (fboundp 'jm_setChild_0) (cl-defgeneric jm_setChild_0 (this)))
(cl-defmethod jm_setChild_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isChild) t))))

    
(unless (fboundp 'jm_isChild_0) (cl-defgeneric jm_isChild_0 (this)))
(cl-defmethod jm_isChild_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isChild)))))

    
(unless (fboundp 'jm_getObjectConfigInterface_0) (cl-defgeneric jm_getObjectConfigInterface_0 (this)))
(cl-defmethod jm_getObjectConfigInterface_0 ((this TransformInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_objectConfigInterface)))))

    
(unless (fboundp 'jm_setObjectConfigInterface_1) (cl-defgeneric jm_setObjectConfigInterface_1 (this p1)))
(cl-defmethod jm_setObjectConfigInterface_1 ((this TransformInfo) l_objectConfigInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_objectConfigInterface) l_objectConfigInterface))))
(JR.inheritStatics "TransformInfo" "TransformInfoInterface")


(JR.classPackage "TransformInfo" "org.allbinary.logic.visual.transform.info")

