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

(defclass TransformInfoInterface (JObject)
  ())

(JR.registerInterfaces (quote TransformInfoInterface) (quote (TableMappingInterface )))

(defun TransformInfoInterface.jnew_0 ()
  (let ((this (make-instance 'TransformInfoInterface)))
    (TransformInfoInterface.jinit_0 this)
    this))

(defun TransformInfoInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))

    
(unless (fboundp 'jm_override_1) (cl-defgeneric jm_override_1 (this p1)))
(cl-defmethod jm_override_1 ((this TransformInfoInterface) l_hashMap)
  (JR.throw (JR.newException "AbstractMethodError" "override")))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this TransformInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setStoreName")))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStoreName")))

    
(unless (fboundp 'jm_getObjectFile_0) (cl-defgeneric jm_getObjectFile_0 (this)))
(cl-defmethod jm_getObjectFile_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getObjectFile")))

    
(unless (fboundp 'jm_getObject_0) (cl-defgeneric jm_getObject_0 (this)))
(cl-defmethod jm_getObject_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getObject")))

    
(unless (fboundp 'jm_getTemplateFilePath_0) (cl-defgeneric jm_getTemplateFilePath_0 (this)))
(cl-defmethod jm_getTemplateFilePath_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTemplateFilePath")))

    
(unless (fboundp 'jm_getTemplateFile_0) (cl-defgeneric jm_getTemplateFile_0 (this)))
(cl-defmethod jm_getTemplateFile_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTemplateFile")))

    
(unless (fboundp 'jm_getTemplate_0) (cl-defgeneric jm_getTemplate_0 (this)))
(cl-defmethod jm_getTemplate_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTemplate")))

    
(unless (fboundp 'jm_getDataFilePath_0) (cl-defgeneric jm_getDataFilePath_0 (this)))
(cl-defmethod jm_getDataFilePath_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDataFilePath")))

    
(unless (fboundp 'jm_getDataFile_0) (cl-defgeneric jm_getDataFile_0 (this)))
(cl-defmethod jm_getDataFile_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDataFile")))

    
(unless (fboundp 'jm_getDataDocument_0) (cl-defgeneric jm_getDataDocument_0 (this)))
(cl-defmethod jm_getDataDocument_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDataDocument")))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this TransformInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setName")))

    
(unless (fboundp 'jm_setObjectFile_1) (cl-defgeneric jm_setObjectFile_1 (this p1)))
(cl-defmethod jm_setObjectFile_1 ((this TransformInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setObjectFile")))

    
(unless (fboundp 'jm_setObject_1) (cl-defgeneric jm_setObject_1 (this p1)))
(cl-defmethod jm_setObject_1 ((this TransformInfoInterface) l_anyType)
  (JR.throw (JR.newException "AbstractMethodError" "setObject")))

    
(unless (fboundp 'jm_setObjectConfigInterface_1) (cl-defgeneric jm_setObjectConfigInterface_1 (this p1)))
(cl-defmethod jm_setObjectConfigInterface_1 ((this TransformInfoInterface) l_transformInfoObjectConfigInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setObjectConfigInterface")))

    
(unless (fboundp 'jm_getObjectConfigInterface_0) (cl-defgeneric jm_getObjectConfigInterface_0 (this)))
(cl-defmethod jm_getObjectConfigInterface_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getObjectConfigInterface")))

    
(unless (fboundp 'jm_setTemplateFile_1) (cl-defgeneric jm_setTemplateFile_1 (this p1)))
(cl-defmethod jm_setTemplateFile_1 ((this TransformInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTemplateFile")))

    
(unless (fboundp 'jm_setTemplate_1) (cl-defgeneric jm_setTemplate_1 (this p1)))
(cl-defmethod jm_setTemplate_1 ((this TransformInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTemplate")))

    
(unless (fboundp 'jm_setDataFile_1) (cl-defgeneric jm_setDataFile_1 (this p1)))
(cl-defmethod jm_setDataFile_1 ((this TransformInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setDataFile")))

    
(unless (fboundp 'jm_setData_1) (cl-defgeneric jm_setData_1 (this p1)))
(cl-defmethod jm_setData_1 ((this TransformInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setData")))

    
(unless (fboundp 'jm_setChild_0) (cl-defgeneric jm_setChild_0 (this)))
(cl-defmethod jm_setChild_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "setChild")))

    
(unless (fboundp 'jm_isChild_0) (cl-defgeneric jm_isChild_0 (this)))
(cl-defmethod jm_isChild_0 ((this TransformInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isChild")))
(JR.inheritStatics "TransformInfoInterface" "TableMappingInterface")


(JR.classPackage "TransformInfoInterface" "org.allbinary.logic.visual.transform.info")

