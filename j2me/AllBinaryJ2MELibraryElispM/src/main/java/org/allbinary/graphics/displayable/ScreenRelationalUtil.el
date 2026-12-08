;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.displayable

(defclass ScreenRelationalUtil (JObject)
  ())

(defvar ScreenRelationalUtil.jcell_instance :jnone)
(defun ScreenRelationalUtil.jstatic_instance ()
  (when (eq ScreenRelationalUtil.jcell_instance :jnone) (setq ScreenRelationalUtil.jcell_instance nil) (setq ScreenRelationalUtil.jcell_instance (ScreenRelationalUtil.jnew_0)))
  ScreenRelationalUtil.jcell_instance)
(defun ScreenRelationalUtil.jset_instance (value) (setq ScreenRelationalUtil.jcell_instance value))
(gv-define-simple-setter ScreenRelationalUtil.jstatic_instance ScreenRelationalUtil.jset_instance)

(defun ScreenRelationalUtil.jnew_0 ()
  (let ((this (make-instance 'ScreenRelationalUtil)))
    (ScreenRelationalUtil.jinit_0 this)
    this))

(defun ScreenRelationalUtil.jinit_0 (this)
  this)

    
(defun ScreenRelationalUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScreenRelationalUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getScaleImage_1) (cl-defgeneric jm_getScaleImage_1 (this p1)))
(cl-defmethod jm_getScaleImage_1 ((this ScreenRelationalUtil) l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getScaleWH_2 this (jm_getWidth_0 l_image) (jm_getHeight_0 l_image))))))

    
(unless (fboundp 'jm_getScaleWH_2) (cl-defgeneric jm_getScaleWH_2 (this p1 p2)))
(cl-defmethod jm_getScaleWH_2 ((this ScreenRelationalUtil) l_aWidth l_aHeight)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getScaleWHA_3 this l_aWidth l_aHeight 20)))))

    
(unless (fboundp 'jm_getScaleWHA_3) (cl-defgeneric jm_getScaleWHA_3 (this p1 p2 p3)))
(cl-defmethod jm_getScaleWHA_3 ((this ScreenRelationalUtil) l_aWidth l_aHeight l_add)
  (let (l_displayInfoSingleton l_last l_width l_height l_largestSize l_scale)
    (cl-block jreturn
        (setf l_displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_last (jm_getLast_0 l_displayInfoSingleton))
        (setf l_width (float (aref l_last (slot-value l_displayInfoSingleton 'f_WIDTH))))
        (setf l_height (float (aref l_last (slot-value l_displayInfoSingleton 'f_HEIGHT))))
        (setf l_largestSize l_width)
        (if (< l_largestSize l_height)
            (progn
            (setf l_largestSize l_height)))
        (setf l_scale (/ l_largestSize (float l_aWidth)))
        (cl-return-from jreturn l_scale))))

    
(unless (fboundp 'jm_getScaledHeight_2) (cl-defgeneric jm_getScaledHeight_2 (this p1 p2)))
(cl-defmethod jm_getScaledHeight_2 ((this ScreenRelationalUtil) l_aWidth l_aHeight)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (* (jm_getScaleWH_2 this l_aWidth l_aHeight) (float l_aHeight)))))))

    
(unless (fboundp 'jm_getScaledHeightAdd_3) (cl-defgeneric jm_getScaledHeightAdd_3 (this p1 p2 p3)))
(cl-defmethod jm_getScaledHeightAdd_3 ((this ScreenRelationalUtil) l_aWidth l_aHeight l_add)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (* (jm_getScaleWHA_3 this l_aWidth l_aHeight l_add) (float l_aHeight)))))))


(JR.classPackage "ScreenRelationalUtil" "org.allbinary.graphics.displayable")

