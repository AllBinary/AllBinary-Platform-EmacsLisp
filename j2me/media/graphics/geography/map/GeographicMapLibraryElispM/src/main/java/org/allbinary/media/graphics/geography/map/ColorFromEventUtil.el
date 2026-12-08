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
;;;; package org.allbinary.media.graphics.geography.map

(defclass ColorFromEventUtil (JObject)
  ((f_YELLOW :initform nil)
   (f_COLOR_INT :initform 0)))

(defvar ColorFromEventUtil.jcell_instance :jnone)
(defun ColorFromEventUtil.jstatic_instance ()
  (when (eq ColorFromEventUtil.jcell_instance :jnone) (setq ColorFromEventUtil.jcell_instance nil) (setq ColorFromEventUtil.jcell_instance (ColorFromEventUtil.jnew_0)))
  ColorFromEventUtil.jcell_instance)
(defun ColorFromEventUtil.jset_instance (value) (setq ColorFromEventUtil.jcell_instance value))
(gv-define-simple-setter ColorFromEventUtil.jstatic_instance ColorFromEventUtil.jset_instance)

(defun ColorFromEventUtil.jnew_0 ()
  (let ((this (make-instance 'ColorFromEventUtil)))
    (ColorFromEventUtil.jinit_0 this)
    this))

(defun ColorFromEventUtil.jinit_0 (this)
    (setf (slot-value this 'f_YELLOW) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_YELLOW))
    (setf (slot-value this 'f_COLOR_INT) (jm_intValue_0 (JR.lexicalField this 'f_YELLOW)))
  this)

    
(defun ColorFromEventUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorFromEventUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getForegroundColor_1) (cl-defgeneric jm_getForegroundColor_1 (this p1)))
(cl-defmethod jm_getForegroundColor_1 ((this ColorFromEventUtil) l_gameCanvasInterface)
  (let (l_color l_geographicMapCompositeInterface l_geographicMapInterface l_foregroundBasicColor)
    (cl-block jreturn
        (setf l_color (JR.lexicalField this 'f_YELLOW))
        (setf l_geographicMapCompositeInterface (jm_getLayerManager_0 l_gameCanvasInterface))
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (if (not (null l_geographicMapInterface))
            (progn
            (setf l_foregroundBasicColor (jm_getForegroundBasicColor_0 l_geographicMapInterface))
            (setf l_color l_foregroundBasicColor)))
        (cl-return-from jreturn l_color))))


(JR.classPackage "ColorFromEventUtil" "org.allbinary.media.graphics.geography.map")

