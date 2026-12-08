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

(defclass ImageRotationUtil (JObject)
  ((f_matrix :initform nil)
   (f_anchor :initform 0)))

(defvar ImageRotationUtil.jcell_instance :jnone)
(defun ImageRotationUtil.jstatic_instance ()
  (when (eq ImageRotationUtil.jcell_instance :jnone) (setq ImageRotationUtil.jcell_instance nil) (setq ImageRotationUtil.jcell_instance (ImageRotationUtil.jnew_0)))
  ImageRotationUtil.jcell_instance)
(defun ImageRotationUtil.jset_instance (value) (setq ImageRotationUtil.jcell_instance value))
(gv-define-simple-setter ImageRotationUtil.jstatic_instance ImageRotationUtil.jset_instance)

    
(defun ImageRotationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageRotationUtil.jstatic_instance)))))

    
(defun ImageRotationUtil.jnew_0 ()
  (let ((this (make-instance 'ImageRotationUtil)))
    (ImageRotationUtil.jinit_0 this)
    this))

(defun ImageRotationUtil.jinit_0 (this)
    (setf (slot-value this 'f_matrix) (Matrix.jnew_0))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createRotatedImage_2) (cl-defgeneric jm_createRotatedImage_2 (this p1 p2)))
(cl-defmethod jm_createRotatedImage_2 ((this ImageRotationUtil) l_originalImage l_rotationInDegrees)
  (let (l_image l_bitmap l_width l_height l_canvas)
    (cl-block jreturn
        (setf l_image (jm_createImageWH_2 (ImageCreationUtil.jm_getInstance_0) (jm_getWidth_0 l_originalImage) (jm_getHeight_0 l_originalImage)))
        (if (jm_isMutable_0 l_image)
            (progn
            (setf l_bitmap (jm_getBitmap_0 l_image))
            (setf l_width (jm_getWidth_0 l_bitmap))
            (setf l_height (jm_getHeight_0 l_bitmap))
            (jm_setRotate_3 (JR.lexicalField this 'f_matrix) (float l_rotationInDegrees) (float (ash l_width (- (logand 1 31)))) (float (ash l_height (- (logand 1 31)))))
            (setf l_canvas (jm_getCanvas_0 l_image))
            (jm_concat_1 l_canvas (JR.lexicalField this 'f_matrix))
            (jm_drawImage_4 (jm_getGraphics_0 l_image) l_originalImage 0 0 (JR.lexicalField this 'f_anchor))
            (cl-return-from jreturn l_image))
            (progn
            (JR.throw (JR.newException "Exception" "Not Mutable")))))))


(JR.classPackage "ImageRotationUtil" "org.allbinary.media.image")

