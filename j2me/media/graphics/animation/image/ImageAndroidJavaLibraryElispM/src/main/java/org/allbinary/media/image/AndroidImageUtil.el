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
;;;; package org.allbinary.media.image

(defclass AndroidImageUtil (JObject)
  ())

(defvar AndroidImageUtil.jcell_instance :jnone)
(defun AndroidImageUtil.jstatic_instance ()
  (when (eq AndroidImageUtil.jcell_instance :jnone) (setq AndroidImageUtil.jcell_instance nil) (setq AndroidImageUtil.jcell_instance (AndroidImageUtil.jnew_0)))
  AndroidImageUtil.jcell_instance)
(defun AndroidImageUtil.jset_instance (value) (setq AndroidImageUtil.jcell_instance value))
(gv-define-simple-setter AndroidImageUtil.jstatic_instance AndroidImageUtil.jset_instance)

(defun AndroidImageUtil.jnew_0 ()
  (let ((this (make-instance 'AndroidImageUtil)))
    (AndroidImageUtil.jinit_0 this)
    this))

(defun AndroidImageUtil.jinit_0 (this)
  this)

    
(defun AndroidImageUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AndroidImageUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_paintBitmap_3) (cl-defgeneric jm_paintBitmap_3 (this p1 p2 p3)))
(cl-defmethod jm_paintBitmap_3 ((this AndroidImageUtil) l_bitmap l_originalBitmap l_paint)
  (let (l_canvas)
    (cl-block jreturn
        (jm_eraseColor_1 l_bitmap (Color.jstatic_TRANSPARENT))
        (setf l_canvas (Canvas.jnew_0))
        (jm_setBitmap_1 l_canvas l_bitmap)
        (jm_drawBitmap_4 l_canvas l_originalBitmap 0.0 0.0 l_paint))))

    
(unless (fboundp 'jm_paint_3) (cl-defgeneric jm_paint_3 (this p1 p2 p3)))
(cl-defmethod jm_paint_3 ((this AndroidImageUtil) l_image l_originalImage l_paint)
  (let (l_androidImage l_canvas l_originalAndroidImage)
    (cl-block jreturn
        (setf l_androidImage l_image)
        (jm_eraseColor_1 (jm_getBitmap_0 l_androidImage) (Color.jstatic_TRANSPARENT))
        (setf l_canvas (jm_getCanvas_0 l_androidImage))
        (setf l_originalAndroidImage l_originalImage)
        (jm_drawBitmap_4 l_canvas (jm_getBitmap_0 l_originalAndroidImage) 0.0 0.0 l_paint))))

    
(unless (fboundp 'jm_rotate_4) (cl-defgeneric jm_rotate_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_rotate_4 ((this AndroidImageUtil) l_image l_originalImage l_matrix l_paint)
  (let (l_androidImage l_canvas l_originalAndroidImage)
    (cl-block jreturn
        (setf l_androidImage l_image)
        (jm_eraseColor_1 (jm_getBitmap_0 l_androidImage) (Color.jstatic_TRANSPARENT))
        (setf l_canvas (jm_getCanvas_0 l_androidImage))
        (jm_concat_1 l_canvas l_matrix)
        (setf l_originalAndroidImage l_originalImage)
        (jm_drawBitmap_4 l_canvas (jm_getBitmap_0 l_originalAndroidImage) 0.0 0.0 l_paint))))


(JR.classPackage "AndroidImageUtil" "org.allbinary.media.image")

