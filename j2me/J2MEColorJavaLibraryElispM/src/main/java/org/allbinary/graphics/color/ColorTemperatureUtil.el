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
;;;; package org.allbinary.graphics.color

(defclass ColorTemperatureUtil (JObject)
  ((f_basicColorFactory :initform nil)))

(defvar ColorTemperatureUtil.jcell_instance :jnone)
(defun ColorTemperatureUtil.jstatic_instance ()
  (when (eq ColorTemperatureUtil.jcell_instance :jnone) (setq ColorTemperatureUtil.jcell_instance nil) (setq ColorTemperatureUtil.jcell_instance (ColorTemperatureUtil.jnew_0)))
  ColorTemperatureUtil.jcell_instance)
(defun ColorTemperatureUtil.jset_instance (value) (setq ColorTemperatureUtil.jcell_instance value))
(gv-define-simple-setter ColorTemperatureUtil.jstatic_instance ColorTemperatureUtil.jset_instance)

(defun ColorTemperatureUtil.jnew_0 ()
  (let ((this (make-instance 'ColorTemperatureUtil)))
    (ColorTemperatureUtil.jinit_0 this)
    this))

(defun ColorTemperatureUtil.jinit_0 (this)
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
  this)

    
(defun ColorTemperatureUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorTemperatureUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getBasicColor_1) (cl-defgeneric jm_getBasicColor_1 (this p1)))
(cl-defmethod jm_getBasicColor_1 ((this ColorTemperatureUtil) l_thirdTemp)
  (let (l_basicColor)
    (cl-block jreturn
        (setf l_basicColor (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_RED))
        (if (> l_thirdTemp 3700)
            (progn
            (setf l_basicColor (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_PURPLE)))
            (if (> l_thirdTemp 3200)
            (progn
            (setf l_basicColor (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_BLUE)))
            (if (> l_thirdTemp 2700)
            (progn
            (setf l_basicColor (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_PUCE)))
            (if (> l_thirdTemp 2200)
            (progn
            (setf l_basicColor (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_WHITE)))
            (if (> l_thirdTemp 1700)
            (progn
            (setf l_basicColor (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_GREEN)))
            (if (> l_thirdTemp 1200)
            (progn
            (setf l_basicColor (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_YELLOW)))
            (if (> l_thirdTemp 700)
            (progn
            (setf l_basicColor (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_ORANGE))))))))))
        (cl-return-from jreturn l_basicColor))))


(JR.classPackage "ColorTemperatureUtil" "org.allbinary.graphics.color")

