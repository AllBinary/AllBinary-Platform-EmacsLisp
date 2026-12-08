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

(defclass ImageJ2SERotationUtil (JObject)
  ((f_imageUtil :initform nil)
   (f_imageJ2SEUtil :initform nil)
   (f_TWO_PIE :initform 0.0)))

(defvar ImageJ2SERotationUtil.jcell_instance :jnone)
(defun ImageJ2SERotationUtil.jstatic_instance ()
  (when (eq ImageJ2SERotationUtil.jcell_instance :jnone) (setq ImageJ2SERotationUtil.jcell_instance nil) (setq ImageJ2SERotationUtil.jcell_instance (ImageJ2SERotationUtil.jnew_0)))
  ImageJ2SERotationUtil.jcell_instance)
(defun ImageJ2SERotationUtil.jset_instance (value) (setq ImageJ2SERotationUtil.jcell_instance value))
(gv-define-simple-setter ImageJ2SERotationUtil.jstatic_instance ImageJ2SERotationUtil.jset_instance)

    
(defun ImageJ2SERotationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageJ2SERotationUtil.jstatic_instance)))))

    
(defun ImageJ2SERotationUtil.jnew_0 ()
  (let ((this (make-instance 'ImageJ2SERotationUtil)))
    (ImageJ2SERotationUtil.jinit_0 this)
    this))

(defun ImageJ2SERotationUtil.jinit_0 (this)
    (setf (slot-value this 'f_imageUtil) (ImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageJ2SEUtil) (ImageJ2SEUtil.jm_getInstance_0))
    (setf (slot-value this 'f_TWO_PIE) (* 2.0 (Math.jstatic_PI)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getRotatedImage_2) (cl-defgeneric jm_getRotatedImage_2 (this p1 p2)))
(cl-defmethod jm_getRotatedImage_2 ((this ImageJ2SERotationUtil) l_bufferedImage l_totalAngle)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRotatedImageRadians_2 this l_bufferedImage (/ (* (JR.lexicalField this 'f_TWO_PIE) (float l_totalAngle)) 360.0))))))

    
(unless (fboundp 'jm_getRotatedImageRadians_2) (cl-defgeneric jm_getRotatedImageRadians_2 (this p1 p2)))
(cl-defmethod jm_getRotatedImageRadians_2 ((this ImageJ2SERotationUtil) l_bufferedImage l_radians)
  (let (l_newBufferedImage)
    (cl-block jreturn
        (setf l_newBufferedImage (jm_create_2 (JR.lexicalField this 'f_imageUtil) (jm_getWidth_1 l_bufferedImage nil) (jm_getHeight_1 l_bufferedImage nil)))
        (cl-return-from jreturn (jm_drawRotatedImageRadians_4 this l_bufferedImage l_newBufferedImage (jm_createGraphics_0 l_newBufferedImage) l_radians)))))

    
(unless (fboundp 'jm_drawRotatedImageRadians_4) (cl-defgeneric jm_drawRotatedImageRadians_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_drawRotatedImageRadians_4 ((this ImageJ2SERotationUtil) l_bufferedImage l_newBufferedImage l_g l_radians)
  (let ()
    (cl-block jreturn
        (jm_rotate_3 l_g l_radians (JR.idiv (jm_getWidth_1 l_newBufferedImage nil) 2) (JR.idiv (jm_getHeight_1 l_newBufferedImage nil) 2))
        (jm_drawImage_6 l_g l_bufferedImage 0 0 (jm_getWidth_1 l_bufferedImage nil) (jm_getHeight_1 l_bufferedImage nil) nil)
        (jm_dispose_0 l_g)
        (cl-return-from jreturn l_newBufferedImage))))

    
(unless (fboundp 'jm_rotateImage_3) (cl-defgeneric jm_rotateImage_3 (this p1 p2 p3)))
(cl-defmethod jm_rotateImage_3 ((this ImageJ2SERotationUtil) l_bufferedImage l_newBufferedImage l_totalAngle)
  (let (l_g)
    (cl-block jreturn
        (setf l_g (jm_createGraphics_0 l_newBufferedImage))
        (jm_setBackground_1 l_g (slot-value (JR.lexicalField this 'f_imageJ2SEUtil) 'f_TRANSPARENT_COLOR))
        (jm_clearRect_4 l_g 0 0 (jm_getWidth_0 l_newBufferedImage) (jm_getHeight_0 l_newBufferedImage))
        (cl-return-from jreturn (jm_drawRotatedImageRadians_4 this l_bufferedImage l_newBufferedImage l_g (/ (* (JR.lexicalField this 'f_TWO_PIE) (float l_totalAngle)) 360.0))))))

    
(unless (fboundp 'jm_createRotatedImage_3) (cl-defgeneric jm_createRotatedImage_3 (this p1 p2 p3)))
(cl-defmethod jm_createRotatedImage_3 ((this ImageJ2SERotationUtil) l_bufferedImage l_newBufferedImage l_totalAngle)
  (let (l_g)
    (cl-block jreturn
        (setf l_g (jm_createGraphics_0 l_newBufferedImage))
        (cl-return-from jreturn (jm_drawRotatedImageRadians_4 this l_bufferedImage l_newBufferedImage l_g (/ (* (JR.lexicalField this 'f_TWO_PIE) (float l_totalAngle)) 360.0))))))

    
(unless (fboundp 'jm_getRotatedImages_3) (cl-defgeneric jm_getRotatedImages_3 (this p1 p2 p3)))
(cl-defmethod jm_getRotatedImages_3 ((this ImageJ2SERotationUtil) l_bufferedImage l_numberOfFrames l_totalAngle)
  (let (l_bufferedImageArray l_arc l_size l_radians l_index)
    (cl-block jreturn
        (setf l_bufferedImageArray (JR.newArray nil l_numberOfFrames))
        (setf l_arc (/ (* (JR.lexicalField this 'f_TWO_PIE) (float l_totalAngle)) 360.0))
        (setf l_size (length l_bufferedImageArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_radians (* (/ l_arc (float l_size)) (float l_index)))
            (setf (aref l_bufferedImageArray l_index) (jm_getRotatedImageRadians_2 this l_bufferedImage l_radians)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_bufferedImageArray))))

    
(unless (fboundp 'jm_createSpriteImage_1) (cl-defgeneric jm_createSpriteImage_1 (this p1)))
(cl-defmethod jm_createSpriteImage_1 ((this ImageJ2SERotationUtil) l_bufferedImageArray)
  (let (l_columns l_rows l_size l_firstBufferedImage l_bufferedImage l_g l_columnIndex l_rowIndex l_nextBufferedImage l_index)
    (cl-block jreturn
        (setf l_columns 9)
        (setf l_rows 0)
        (setf l_size (length l_bufferedImageArray))
        (if (< l_size l_columns)
            (progn
            (setf l_columns l_size)))
        (setf l_rows (JR.idiv l_size l_columns))
        (if (/= (JR.rem l_size l_columns) 0)
            (progn
            (setf l_rows (JR.i32 (+ l_rows 1)))))
        (setf l_firstBufferedImage (aref l_bufferedImageArray 0))
        (setf l_bufferedImage (jm_create_2 (JR.lexicalField this 'f_imageUtil) (JR.i32 (* (jm_getWidth_1 l_firstBufferedImage nil) l_columns)) (JR.i32 (* (jm_getHeight_1 l_firstBufferedImage nil) l_rows))))
        (setf l_g (jm_createGraphics_0 l_bufferedImage))
        (setf l_columnIndex 0)
        (setf l_rowIndex 0)
        (setf l_nextBufferedImage nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (and (/= (JR.idiv l_index 9) 0) (= (JR.rem l_index 9) 0))
                (progn
                (setf l_rowIndex (JR.i32 (+ l_rowIndex 1)))
                (setf l_columnIndex 0)))
            (setf l_nextBufferedImage (aref l_bufferedImageArray l_index))
            (jm_drawImage_6 l_g l_nextBufferedImage (JR.i32 (* (jm_getWidth_1 l_nextBufferedImage nil) l_columnIndex)) (JR.i32 (* (jm_getHeight_1 l_nextBufferedImage nil) l_rowIndex)) (jm_getWidth_1 l_nextBufferedImage nil) (jm_getHeight_1 l_nextBufferedImage nil) nil)
            (setf l_columnIndex (JR.i32 (+ l_columnIndex 1))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_dispose_0 l_g)
        (cl-return-from jreturn l_bufferedImage))))


(JR.classPackage "ImageJ2SERotationUtil" "org.allbinary.media.image")

