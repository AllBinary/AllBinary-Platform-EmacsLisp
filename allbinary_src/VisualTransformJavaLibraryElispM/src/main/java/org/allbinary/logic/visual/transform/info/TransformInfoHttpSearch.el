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

(defclass TransformInfoHttpSearch (TransformInfoHttp)
  ())

    
(defun TransformInfoHttpSearch.jnew_1 (l_searchRequest)
  (let ((this (make-instance 'TransformInfoHttpSearch)))
    (TransformInfoHttpSearch.jinit_1 this l_searchRequest)
    this))

(defun TransformInfoHttpSearch.jinit_1 (this l_searchRequest)
  (let (l_dataFileName)
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoHttp" 2 this (jm_getPropertiesHashMap_0 l_searchRequest) (jm_getPageContext_0 l_searchRequest)) nil)
        (if (not (null (jm_getName_0 (jm_getStoreFront_0 l_searchRequest))))
            (progn
            (jm_setStoreName_1 this (jm_getName_0 (jm_getStoreFront_0 l_searchRequest))))
            (progn
            (jm_setStoreName_1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
        (setf l_dataFileName (jm_getXslFile_0 l_searchRequest))
        (jm_setTemplateFile_1 this l_dataFileName)))
  this)

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this TransformInfoHttpSearch))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
        (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
        (jm_append_1 l_stringBuffer (jm_getStoreName_0 this))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getTemplateFilePath_0) (cl-defgeneric jm_getTemplateFilePath_0 (this)))
(cl-defmethod jm_getTemplateFilePath_0 ((this TransformInfoHttpSearch))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (jm_getPath_0 this) (jm_getTemplateFile_0 this))))))

    
(unless (fboundp 'jm_getObjectConfigFilePath_0) (cl-defgeneric jm_getObjectConfigFilePath_0 (this)))
(cl-defmethod jm_getObjectConfigFilePath_0 ((this TransformInfoHttpSearch))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (jm_getPath_0 this) (jm_getObjectConfigFile_0 this))))))

    
(unless (fboundp 'jm_getDataFilePath_0) (cl-defgeneric jm_getDataFilePath_0 (this)))
(cl-defmethod jm_getDataFilePath_0 ((this TransformInfoHttpSearch))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (jm_getPath_0 this) (jm_getDataFile_0 this))))))
(JR.inheritStatics "TransformInfoHttpSearch" "TransformInfoHttp")


(JR.classPackage "TransformInfoHttpSearch" "org.allbinary.logic.visual.transform.info")

