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

;Hack class should not exist
(defclass TransformInfoBasic (AbContext)
  ((f_storeFrontInterface :initform nil)))

(JR.registerInterfaces (quote TransformInfoBasic) (quote (TransformInfoHttpInterface )))

    
(defun TransformInfoBasic.jnew_3 (l_storeFrontInterface l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'TransformInfoBasic)))
    (TransformInfoBasic.jinit_3 this l_storeFrontInterface l_propertiesHashMap l_pageContext)
    this))

(defun TransformInfoBasic.jinit_3 (this l_storeFrontInterface l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbContext" 2 this l_propertiesHashMap l_pageContext)
     nil)
        (setf (JR.lexicalField this 'f_storeFrontInterface) l_storeFrontInterface)))
  this)

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 (JR.lexicalField this 'f_storeFrontInterface))))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED)))))

    
(unless (fboundp 'jm_override_1) (cl-defgeneric jm_override_1 (this p1)))
(cl-defmethod jm_override_1 ((this TransformInfoBasic) l_hashMap)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getObjectFile_0) (cl-defgeneric jm_getObjectFile_0 (this)))
(cl-defmethod jm_getObjectFile_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getObject_0) (cl-defgeneric jm_getObject_0 (this)))
(cl-defmethod jm_getObject_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getObjectConfigInterface_0) (cl-defgeneric jm_getObjectConfigInterface_0 (this)))
(cl-defmethod jm_getObjectConfigInterface_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setObjectConfigInterface_1) (cl-defgeneric jm_setObjectConfigInterface_1 (this p1)))
(cl-defmethod jm_setObjectConfigInterface_1 ((this TransformInfoBasic) l_transformInfoObjectConfigInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getTemplateFilePath_0) (cl-defgeneric jm_getTemplateFilePath_0 (this)))
(cl-defmethod jm_getTemplateFilePath_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTemplateFile_0) (cl-defgeneric jm_getTemplateFile_0 (this)))
(cl-defmethod jm_getTemplateFile_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTemplate_0) (cl-defgeneric jm_getTemplate_0 (this)))
(cl-defmethod jm_getTemplate_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getDataFilePath_0) (cl-defgeneric jm_getDataFilePath_0 (this)))
(cl-defmethod jm_getDataFilePath_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getDataFile_0) (cl-defgeneric jm_getDataFile_0 (this)))
(cl-defmethod jm_getDataFile_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getDataDocument_0) (cl-defgeneric jm_getDataDocument_0 (this)))
(cl-defmethod jm_getDataDocument_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this TransformInfoBasic) l_value)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this TransformInfoBasic) l_value)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setObjectFile_1) (cl-defgeneric jm_setObjectFile_1 (this p1)))
(cl-defmethod jm_setObjectFile_1 ((this TransformInfoBasic) l_value)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setObject_1) (cl-defgeneric jm_setObject_1 (this p1)))
(cl-defmethod jm_setObject_1 ((this TransformInfoBasic) l_anyType)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setObjectConfigFile_1) (cl-defgeneric jm_setObjectConfigFile_1 (this p1)))
(cl-defmethod jm_setObjectConfigFile_1 ((this TransformInfoBasic) l_value)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setTemplateFile_1) (cl-defgeneric jm_setTemplateFile_1 (this p1)))
(cl-defmethod jm_setTemplateFile_1 ((this TransformInfoBasic) l_value)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setTemplate_1) (cl-defgeneric jm_setTemplate_1 (this p1)))
(cl-defmethod jm_setTemplate_1 ((this TransformInfoBasic) l_value)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setDataFile_1) (cl-defgeneric jm_setDataFile_1 (this p1)))
(cl-defmethod jm_setDataFile_1 ((this TransformInfoBasic) l_value)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setData_1) (cl-defgeneric jm_setData_1 (this p1)))
(cl-defmethod jm_setData_1 ((this TransformInfoBasic) l_value)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setChild_0) (cl-defgeneric jm_setChild_0 (this)))
(cl-defmethod jm_setChild_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isChild_0) (cl-defgeneric jm_isChild_0 (this)))
(cl-defmethod jm_isChild_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getImportUriPath_0) (cl-defgeneric jm_getImportUriPath_0 (this)))
(cl-defmethod jm_getImportUriPath_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setImportUriPath_1) (cl-defgeneric jm_setImportUriPath_1 (this p1)))
(cl-defmethod jm_setImportUriPath_1 ((this TransformInfoBasic) l_importUriPath)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getWeblisketSession_0) (cl-defgeneric jm_getWeblisketSession_0 (this)))
(cl-defmethod jm_getWeblisketSession_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbContext) (function jm_getWeblisketSession_0) this)))))

    
(unless (fboundp 'jm_getPageContext_0) (cl-defgeneric jm_getPageContext_0 (this)))
(cl-defmethod jm_getPageContext_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbContext) (function jm_getPageContext_0) this)))))

    
(unless (fboundp 'jm_getPropertiesHashMap_0) (cl-defgeneric jm_getPropertiesHashMap_0 (this)))
(cl-defmethod jm_getPropertiesHashMap_0 ((this TransformInfoBasic))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AbContext) (function jm_getPropertiesHashMap_0) this)))))
(JR.inheritStatics "TransformInfoBasic" "AbContext")
(JR.inheritStatics "TransformInfoBasic" "TransformInfoHttpInterface")


(JR.classPackage "TransformInfoBasic" "org.allbinary.logic.visual.transform.info")

