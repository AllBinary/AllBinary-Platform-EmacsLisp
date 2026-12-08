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

(defclass TransformInfoHttp (TransformInfo)
  ((f_logUtil :initform nil)
   (f_abContext :initform nil)))

(JR.registerInterfaces (quote TransformInfoHttp) (quote (TransformInfoHttpInterface )))

    
(defun TransformInfoHttp.jnew_3 (l_propertiesHashMap l_pageContext l_crud)
  (let ((this (make-instance 'TransformInfoHttp)))
    (TransformInfoHttp.jinit_3 this l_propertiesHashMap l_pageContext l_crud)
    this))

(defun TransformInfoHttp.jinit_3 (this l_propertiesHashMap l_pageContext l_crud)
  (JR.overload (list
    (list (function TransformInfoHttp.jinit_3__1) (list "?" "L:HashMap" "L:PageContext" "Z"))
    (list (function TransformInfoHttp.jinit_3__2) (list "?" "L:HttpServletRequest" "L:HashMap" "L:PageContext"))
    (list (function TransformInfoHttp.jinit_3__3) (list "?" "L:HashMap" "L:HashMap" "L:PageContext"))) this l_propertiesHashMap l_pageContext l_crud))

(defun TransformInfoHttp.jinit_3__1 (this l_propertiesHashMap l_pageContext l_crud)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfo" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_abContext) (AbContext.jnew_2 l_propertiesHashMap l_pageContext))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Properties HashMap: " (jm_toString_0 l_propertiesHashMap)) this "Constructor(HashMap, PageContext, boolean)")))
        (jm_override_1 this l_propertiesHashMap)))
  this)

    
(defun TransformInfoHttp.jinit_3__2 (this l_request l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfo" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_abContext) (AbContext.jnew_2 l_propertiesHashMap l_pageContext))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Properties HashMap: " (jm_toString_0 l_propertiesHashMap)) this "Constructor(HttpServletRequest, HashMap, PageContext)")))
        (jm_set_1 this (jm_toHashMap_0 (RequestParams.jnew_1 l_request)))
        (jm_override_1 this l_propertiesHashMap)))
  this)

    
(defun TransformInfoHttp.jinit_3__3 (this l_databaseHashMap l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfo" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_abContext) (AbContext.jnew_2 l_propertiesHashMap l_pageContext))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Properties HashMap: " (jm_toString_0 l_propertiesHashMap)) this "Constructor(HashMap, HashMap, PageContext)")))
        (jm_set_1 this l_databaseHashMap)))
  this)

    
(defun TransformInfoHttp.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'TransformInfoHttp)))
    (TransformInfoHttp.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun TransformInfoHttp.jinit_2 (this l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfo" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_abContext) (AbContext.jnew_2 l_propertiesHashMap l_pageContext))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Properties HashMap: " (jm_toString_0 l_propertiesHashMap)) this "Constructor(HashMap, PageContext)")))
        (jm_set_1 this l_propertiesHashMap)))
  this)

    
(defun TransformInfoHttp.jnew_1 (l_parentViewOfThisTransformInfoInterface)
  (let ((this (make-instance 'TransformInfoHttp)))
    (TransformInfoHttp.jinit_1 this l_parentViewOfThisTransformInfoInterface)
    this))

(defun TransformInfoHttp.jinit_1 (this l_parentViewOfThisTransformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfo" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_abContext) (AbContext.jnew_2 (jm_getPropertiesHashMap_0 l_parentViewOfThisTransformInfoInterface) (jm_getPageContext_0 l_parentViewOfThisTransformInfoInterface)))))
  this)

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this TransformInfoHttp) l_hashMap)
  (let (l_transformInfoData l_stringValidationUtil l_objectConfigString)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Properties HashMap: " (jm_toString_0 l_hashMap)) this "set()")))
        (setf l_transformInfoData (TransformInfoData.jm_getInstance_0))
        (jm_setName_1 this (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_NAME)))
        (jm_setStoreName_1 this (jm_get_1 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (jm_setObjectFile_1 this (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECTFILENAME)))
        (jm_setObject_1 this (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECT)))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (setf l_objectConfigString (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECTCONFIG)))
        (if (jm_isValidRequired_3 l_stringValidationUtil l_objectConfigString 10 (AbSqlData.jstatic_MAXBLOB))
            (progn
            (jm_setObjectConfig_1 this l_objectConfigString))
            (progn
            (jm_setObjectConfig_1 this (jm_toString_0 (TransformInfoObjectConfig.jnew_1 this)))))
        (if (not (jm_isEmpty_1 l_stringValidationUtil (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECTCONFIGFILENAME))))
            (progn
            (jm_setObjectConfigFile_1 this (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_OBJECTCONFIGFILENAME)))))
        (jm_setTemplateFile_1 this (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_TEMPLATEFILENAME)))
        (jm_setTemplate_1 this (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_TEMPLATE)))
        (jm_setDataFile_1 this (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_DATAFILENAME)))
        (jm_setData_1 this (jm_get_1 l_hashMap (slot-value l_transformInfoData 'f_DATA)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_log_0 this) this "set()"))))))

    
(unless (fboundp 'jm_getWeblisketSession_0) (cl-defgeneric jm_getWeblisketSession_0 (this)))
(cl-defmethod jm_getWeblisketSession_0 ((this TransformInfoHttp))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWeblisketSession_0 (JR.lexicalField this 'f_abContext))))))

    
(unless (fboundp 'jm_getPageContext_0) (cl-defgeneric jm_getPageContext_0 (this)))
(cl-defmethod jm_getPageContext_0 ((this TransformInfoHttp))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getPageContext_0 (JR.lexicalField this 'f_abContext))))))

    
(unless (fboundp 'jm_getPropertiesHashMap_0) (cl-defgeneric jm_getPropertiesHashMap_0 (this)))
(cl-defmethod jm_getPropertiesHashMap_0 ((this TransformInfoHttp))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getPropertiesHashMap_0 (JR.lexicalField this 'f_abContext))))))

    
(unless (fboundp 'jm_getTemplateFilePath_0) (cl-defgeneric jm_getTemplateFilePath_0 (this)))
(cl-defmethod jm_getTemplateFilePath_0 ((this TransformInfoHttp))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH)) (jm_getTemplateFile_0 this))))))

    
(unless (fboundp 'jm_getObjectConfigFilePath_0) (cl-defgeneric jm_getObjectConfigFilePath_0 (this)))
(cl-defmethod jm_getObjectConfigFilePath_0 ((this TransformInfoHttp))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH)) (jm_getObjectConfigFile_0 this))))))

    
(unless (fboundp 'jm_getDataFilePath_0) (cl-defgeneric jm_getDataFilePath_0 (this)))
(cl-defmethod jm_getDataFilePath_0 ((this TransformInfoHttp))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH)) (jm_getDataFile_0 this))))))
(JR.inheritStatics "TransformInfoHttp" "TransformInfo")
(JR.inheritStatics "TransformInfoHttp" "TransformInfoHttpInterface")


(JR.classPackage "TransformInfoHttp" "org.allbinary.logic.visual.transform.info")

