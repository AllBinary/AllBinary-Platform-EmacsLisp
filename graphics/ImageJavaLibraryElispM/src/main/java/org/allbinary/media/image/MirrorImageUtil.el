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

(defclass MirrorImageUtil (JObject)
  ((f_logUtil :initform nil)
   (f_imageUtil :initform nil)))

(defvar MirrorImageUtil.jcell_instance :jnone)
(defun MirrorImageUtil.jstatic_instance ()
  (when (eq MirrorImageUtil.jcell_instance :jnone) (setq MirrorImageUtil.jcell_instance nil) (setq MirrorImageUtil.jcell_instance (MirrorImageUtil.jnew_0)))
  MirrorImageUtil.jcell_instance)
(defun MirrorImageUtil.jset_instance (value) (setq MirrorImageUtil.jcell_instance value))
(gv-define-simple-setter MirrorImageUtil.jstatic_instance MirrorImageUtil.jset_instance)

    
(defun MirrorImageUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MirrorImageUtil.jstatic_instance)))))

    
(defun MirrorImageUtil.jnew_0 ()
  (let ((this (make-instance 'MirrorImageUtil)))
    (MirrorImageUtil.jinit_0 this)
    this))

(defun MirrorImageUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageUtil) (ImageUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getImage_3) (cl-defgeneric jm_getImage_3 (this p1 p2 p3)))
(cl-defmethod jm_getImage_3 ((this MirrorImageUtil) l_bufferedImage l_verticle l_horizontal)
  (let (l_newBufferedImage l_g l_tx l_op)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "getImage")
        (setf l_newBufferedImage (jm_create_2 (JR.lexicalField this 'f_imageUtil) (jm_getWidth_1 l_bufferedImage nil) (jm_getHeight_1 l_bufferedImage nil)))
        (setf l_g (jm_createGraphics_0 l_newBufferedImage))
        (if l_verticle
            (progn
            (setf l_tx (AffineTransform.jm_getScaleInstance_2 1 (JR.i32 (- 1))))
            (jm_translate_2 l_tx 0 (JR.i32 (- (jm_getHeight_1 l_bufferedImage nil))))
            (setf l_op (AffineTransformOp.jnew_2 l_tx (AffineTransformOp.jstatic_TYPE_NEAREST_NEIGHBOR)))
            (setf l_bufferedImage (jm_filter_2 l_op l_bufferedImage nil))))
        (if l_horizontal
            (progn
            (setf l_tx (AffineTransform.jm_getScaleInstance_2 (JR.i32 (- 1)) 1))
            (jm_translate_2 l_tx (JR.i32 (- (jm_getWidth_1 l_bufferedImage nil))) 0)
            (setf l_op (AffineTransformOp.jnew_2 l_tx (AffineTransformOp.jstatic_TYPE_NEAREST_NEIGHBOR)))
            (setf l_bufferedImage (jm_filter_2 l_op l_bufferedImage nil))))
        (jm_drawImage_6 l_g l_bufferedImage 0 0 (jm_getWidth_1 l_bufferedImage nil) (jm_getHeight_1 l_bufferedImage nil) nil)
        (jm_dispose_0 l_g)
        (cl-return-from jreturn l_newBufferedImage))))

    
(unless (fboundp 'jm_getImages_3) (cl-defgeneric jm_getImages_3 (this p1 p2 p3)))
(cl-defmethod jm_getImages_3 ((this MirrorImageUtil) l_bufferedImage l_verticle l_horizontal)
  (let (l_width l_height l_cellHeight l_cellWidth l_numberOfFramesPerOrientation l_numberOfFrames l_bufferedImageArray l_y l_x l_index)
    (cl-block jreturn
        (setf l_width (jm_getWidth_0 l_bufferedImage))
        (setf l_height (jm_getHeight_0 l_bufferedImage))
        (setf l_cellHeight l_height)
        (setf l_cellWidth l_height)
        (setf l_numberOfFramesPerOrientation (JR.idiv l_width l_cellWidth))
        (setf l_numberOfFrames l_numberOfFramesPerOrientation)
        (if l_verticle
            (progn
            (setf l_numberOfFrames (JR.i32 (* l_numberOfFrames 2)))))
        (if l_horizontal
            (progn
            (setf l_numberOfFrames (JR.i32 (* l_numberOfFrames 2)))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "numberOfFramesPerOrientation: " (JR.str l_numberOfFramesPerOrientation)) " numberOfFrames: ") (JR.str l_numberOfFrames)) this "getImages")
        (setf l_bufferedImageArray (JR.newArray nil l_numberOfFrames))
        (setf l_y 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfFramesPerOrientation)
                (cl-block jcontinue
            (setf l_x (JR.i32 (* l_index l_cellWidth)))
            (setf (aref l_bufferedImageArray l_index) (jm_getSubimage_4 l_bufferedImage l_x l_y l_cellWidth l_cellHeight)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfFramesPerOrientation)
                (cl-block jcontinue
            (setf (aref l_bufferedImageArray (JR.i32 (+ l_index l_numberOfFramesPerOrientation))) (jm_getImage_3 this (aref l_bufferedImageArray l_index) l_verticle l_horizontal)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_bufferedImageArray))))


(JR.classPackage "MirrorImageUtil" "org.allbinary.media.image")

