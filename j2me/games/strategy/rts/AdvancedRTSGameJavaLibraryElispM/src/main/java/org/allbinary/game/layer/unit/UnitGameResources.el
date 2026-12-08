;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.unit

(defclass UnitGameResources (BasicGameResources)
  ((f_NAME :initform nil)
   (f_RESOURCE_ICON_ANIMATION :initform nil)
   (f_RESOURCE_ICON_BUILD :initform nil)
   (f_RESOURCE_ICON :initform nil)
   (f_ICON_SIZE :initform nil)))

(defvar UnitGameResources.jcell_ICON :jnone)
(defun UnitGameResources.jstatic_ICON ()
  (when (eq UnitGameResources.jcell_ICON :jnone) (setq UnitGameResources.jcell_ICON nil) (setq UnitGameResources.jcell_ICON "_icon"))
  UnitGameResources.jcell_ICON)
(defun UnitGameResources.jset_ICON (value) (setq UnitGameResources.jcell_ICON value))
(gv-define-simple-setter UnitGameResources.jstatic_ICON UnitGameResources.jset_ICON)

(defvar UnitGameResources.jcell_BUILD :jnone)
(defun UnitGameResources.jstatic_BUILD ()
  (when (eq UnitGameResources.jcell_BUILD :jnone) (setq UnitGameResources.jcell_BUILD nil) (setq UnitGameResources.jcell_BUILD "_build"))
  UnitGameResources.jcell_BUILD)
(defun UnitGameResources.jset_BUILD (value) (setq UnitGameResources.jcell_BUILD value))
(gv-define-simple-setter UnitGameResources.jstatic_BUILD UnitGameResources.jset_BUILD)

(defvar UnitGameResources.jcell_DESTROY :jnone)
(defun UnitGameResources.jstatic_DESTROY ()
  (when (eq UnitGameResources.jcell_DESTROY :jnone) (setq UnitGameResources.jcell_DESTROY nil) (setq UnitGameResources.jcell_DESTROY "_destroy"))
  UnitGameResources.jcell_DESTROY)
(defun UnitGameResources.jset_DESTROY (value) (setq UnitGameResources.jcell_DESTROY value))
(gv-define-simple-setter UnitGameResources.jstatic_DESTROY UnitGameResources.jset_DESTROY)

(defvar UnitGameResources.jcell_ICON_BUILD :jnone)
(defun UnitGameResources.jstatic_ICON_BUILD ()
  (when (eq UnitGameResources.jcell_ICON_BUILD :jnone) (setq UnitGameResources.jcell_ICON_BUILD nil) (setq UnitGameResources.jcell_ICON_BUILD (JR.concat "_icon" (UnitGameResources.jstatic_BUILD))))
  UnitGameResources.jcell_ICON_BUILD)
(defun UnitGameResources.jset_ICON_BUILD (value) (setq UnitGameResources.jcell_ICON_BUILD value))
(gv-define-simple-setter UnitGameResources.jstatic_ICON_BUILD UnitGameResources.jset_ICON_BUILD)

    
(defun UnitGameResources.jnew_0 ()
  (let ((this (make-instance 'UnitGameResources)))
    (UnitGameResources.jinit_0 this)
    this))

(defun UnitGameResources.jinit_0 (this)
  (JR.superInit "BasicGameResources" 0 this)
    (setf (slot-value this 'f_NAME) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON_ANIMATION) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON_BUILD) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ICON_SIZE) "_64_by_64.png")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_append_2) (cl-defgeneric jm_append_2 (this p1 p2)))
(cl-defmethod jm_append_2 ((this UnitGameResources) l_ROOT l_sizeString)
  (let (l_string)
    (cl-block jreturn
        (JR.superCall (quote BasicGameResources) (function jm_append_2) this l_ROOT l_sizeString)
        (setf l_string (jm_getName_0 (GameGraphicsResourceUtil.jm_getInstance_0)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (UnitGameResources.jstatic_DESTROY))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_sizeString)
        (setf (JR.lexicalField this 'f_RESOURCE_DESTROY) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (UnitGameResources.jstatic_ICON))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_ROOT)
        (setf (JR.lexicalField this 'f_RESOURCE_ICON_ANIMATION) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (UnitGameResources.jstatic_ICON))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (JR.lexicalField this 'f_ICON_SIZE))
        (setf (JR.lexicalField this 'f_RESOURCE_ICON) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (UnitGameResources.jstatic_ICON_BUILD))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (JR.lexicalField this 'f_ICON_SIZE))
        (setf (JR.lexicalField this 'f_RESOURCE_ICON_BUILD) (JR.toString (BasicGameResources.jstatic_stringBuffer))))))

    
(unless (fboundp 'jm_getString_0) (cl-defgeneric jm_getString_0 (this)))
(cl-defmethod jm_getString_0 ((this UnitGameResources))
  (let ()
    (cl-block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (cl-return-from jreturn (jm_getStringForFeature_1 (GameGraphicsResourceUtil.jm_getInstance_0) (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_SPRITE_QUARTER_ROTATION_GRAPHICS))))
            (progn
            (cl-return-from jreturn (JR.superCall (quote BasicGameResources) (function jm_getString_0) this)))))))
(JR.inheritStatics "UnitGameResources" "BasicGameResources")


(JR.classPackage "UnitGameResources" "org.allbinary.game.layer.unit")

