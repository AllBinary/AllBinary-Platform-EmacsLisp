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
;;;; package org.allbinary.logic.visual.transform.template.util

(defclass TransformTemplateCustomizerUtil (JObject)
  ((f_logUtil :initform nil)
   (f_CUSTOMIZER_NAME :initform nil)
   (f_BODY_VIEWNAMEKEY :initform nil)
   (f_TITLE_VIEWNAMEKEY :initform nil)
   (f_GLOBALS_NEW :initform nil)
   (f_GLOBALS_INSERT :initform nil)
   (f_GLOBALS_DELETE :initform nil)
   (f_GLOBALS_EDIT :initform nil)
   (f_GLOBALS_UPDATE :initform nil)))

(defvar TransformTemplateCustomizerUtil.jcell_instance :jnone)
(defun TransformTemplateCustomizerUtil.jstatic_instance ()
  (when (eq TransformTemplateCustomizerUtil.jcell_instance :jnone) (setq TransformTemplateCustomizerUtil.jcell_instance nil) (setq TransformTemplateCustomizerUtil.jcell_instance (TransformTemplateCustomizerUtil.jnew_0)))
  TransformTemplateCustomizerUtil.jcell_instance)
(defun TransformTemplateCustomizerUtil.jset_instance (value) (setq TransformTemplateCustomizerUtil.jcell_instance value))
(gv-define-simple-setter TransformTemplateCustomizerUtil.jstatic_instance TransformTemplateCustomizerUtil.jset_instance)

    
(defun TransformTemplateCustomizerUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformTemplateCustomizerUtil.jstatic_instance)))))

    
(defun TransformTemplateCustomizerUtil.jnew_0 ()
  (let ((this (make-instance 'TransformTemplateCustomizerUtil)))
    (TransformTemplateCustomizerUtil.jinit_0 this)
    this))

(defun TransformTemplateCustomizerUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
  (let (l_commonStrings l_SPACE)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_SPACE (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (setf (JR.lexicalField this 'f_CUSTOMIZER_NAME) (JR.concat l_SPACE (CustomizerTransformInfoData.jstatic_NAME)))
        (setf (JR.lexicalField this 'f_BODY_VIEWNAMEKEY) (JR.concat l_SPACE (slot-value (BodyData.jm_getInstance_0) 'f_VIEWNAMEKEY)))
        (setf (JR.lexicalField this 'f_TITLE_VIEWNAMEKEY) (JR.concat l_SPACE (slot-value (TitleData.jm_getInstance_0) 'f_VIEWNAMEKEY)))
        (setf (JR.lexicalField this 'f_GLOBALS_NEW) (JR.concat (GLOBALS2.jstatic_NEW) l_SPACE))
        (setf (JR.lexicalField this 'f_GLOBALS_INSERT) (JR.concat (slot-value l_commonStrings 'f_INSERT) l_SPACE))
        (setf (JR.lexicalField this 'f_GLOBALS_DELETE) (JR.concat (slot-value l_commonStrings 'f_DELETE) l_SPACE))
        (setf (JR.lexicalField this 'f_GLOBALS_EDIT) (JR.concat (GLOBALS2.jstatic_EDIT) l_SPACE))
        (setf (JR.lexicalField this 'f_GLOBALS_UPDATE) (JR.concat (slot-value l_commonStrings 'f_UPDATE) l_SPACE))))
  this)

    
(unless (fboundp 'jm_getPageNameHack_2) (cl-defgeneric jm_getPageNameHack_2 (this p1 p2)))
(cl-defmethod jm_getPageNameHack_2 ((this TransformTemplateCustomizerUtil) l_viewName l_storeName)
  (let (l_SPACE l_ONE_EMPTY_STRING_ARRAY l_hashMap l_replace l_rootViewName)
    (cl-block jreturn
        (setf l_SPACE (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (setf l_ONE_EMPTY_STRING_ARRAY (slot-value (StringUtil.jm_getInstance_0) 'f_ONE_EMPTY_STRING_ARRAY))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (vector (JR.concat l_viewName l_SPACE)) l_ONE_EMPTY_STRING_ARRAY)
        (jm_put_2 l_hashMap (vector (JR.concat l_storeName l_SPACE)) l_ONE_EMPTY_STRING_ARRAY)
        (jm_put_2 l_hashMap (vector (JR.lexicalField this 'f_CUSTOMIZER_NAME)) l_ONE_EMPTY_STRING_ARRAY)
        (jm_put_2 l_hashMap (vector (JR.lexicalField this 'f_BODY_VIEWNAMEKEY)) l_ONE_EMPTY_STRING_ARRAY)
        (jm_put_2 l_hashMap (vector (JR.lexicalField this 'f_TITLE_VIEWNAMEKEY)) l_ONE_EMPTY_STRING_ARRAY)
        (jm_put_2 l_hashMap (vector (JR.lexicalField this 'f_GLOBALS_NEW)) l_ONE_EMPTY_STRING_ARRAY)
        (jm_put_2 l_hashMap (vector (JR.lexicalField this 'f_GLOBALS_INSERT)) l_ONE_EMPTY_STRING_ARRAY)
        (jm_put_2 l_hashMap (vector (JR.lexicalField this 'f_GLOBALS_DELETE)) l_ONE_EMPTY_STRING_ARRAY)
        (jm_put_2 l_hashMap (vector (JR.lexicalField this 'f_GLOBALS_EDIT)) l_ONE_EMPTY_STRING_ARRAY)
        (jm_put_2 l_hashMap (vector (JR.lexicalField this 'f_GLOBALS_UPDATE)) l_ONE_EMPTY_STRING_ARRAY)
        (setf l_replace nil)
        (setf l_rootViewName (jm_all_1 l_replace l_viewName))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "RootViewName for ObjectConfig: " l_rootViewName) this "getPageNameHack")))
        (cl-return-from jreturn l_rootViewName))))


(JR.classPackage "TransformTemplateCustomizerUtil" "org.allbinary.logic.visual.transform.template.util")

