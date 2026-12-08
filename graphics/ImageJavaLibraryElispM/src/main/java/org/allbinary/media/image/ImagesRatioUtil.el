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

(defclass ImagesRatioUtil (JObject)
  ((f_logUtil :initform nil)
   (f_imageUtil :initform nil)))

(defvar ImagesRatioUtil.jcell_instance :jnone)
(defun ImagesRatioUtil.jstatic_instance ()
  (when (eq ImagesRatioUtil.jcell_instance :jnone) (setq ImagesRatioUtil.jcell_instance nil) (setq ImagesRatioUtil.jcell_instance (ImagesRatioUtil.jnew_0)))
  ImagesRatioUtil.jcell_instance)
(defun ImagesRatioUtil.jset_instance (value) (setq ImagesRatioUtil.jcell_instance value))
(gv-define-simple-setter ImagesRatioUtil.jstatic_instance ImagesRatioUtil.jset_instance)

    
(defun ImagesRatioUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImagesRatioUtil.jstatic_instance)))))

    
(defun ImagesRatioUtil.jnew_0 ()
  (let ((this (make-instance 'ImagesRatioUtil)))
    (ImagesRatioUtil.jinit_0 this)
    this))

(defun ImagesRatioUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageUtil) (ImageUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isEqual_2) (cl-defgeneric jm_isEqual_2 (this p1 p2)))
(cl-defmethod jm_isEqual_2 ((this ImagesRatioUtil) l_bufferedImageArray l_totalImages)
  (let (l_end l_ratio l_index)
    (cl-block jreturn
        (setf l_end l_totalImages)
        (if (< (length l_bufferedImageArray) l_totalImages)
            (progn
            (setf l_end (length l_bufferedImageArray))))
        (setf l_ratio (/ (float (jm_getWidth_0 (aref l_bufferedImageArray 0))) (float (jm_getHeight_0 (aref l_bufferedImageArray 0)))))
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index l_end)
                (cl-block jcontinue
            (if (/= l_ratio (/ (float (jm_getWidth_0 (aref l_bufferedImageArray l_index))) (float (jm_getHeight_0 (aref l_bufferedImageArray l_index)))))
                (progn
                (cl-return-from jreturn nil))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getAverage_2) (cl-defgeneric jm_getAverage_2 (this p1 p2)))
(cl-defmethod jm_getAverage_2 ((this ImagesRatioUtil) l_bufferedImageArray l_totalImages)
  (let (l_ratio l_end l_index)
    (cl-block jreturn
        (setf l_ratio 0.0)
        (setf l_end l_totalImages)
        (if (< (length l_bufferedImageArray) l_totalImages)
            (progn
            (setf l_end (length l_bufferedImageArray))))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_end)
                (cl-block jcontinue
            (setf l_ratio (+ l_ratio (/ (float (jm_getWidth_0 (aref l_bufferedImageArray l_index))) (float (jm_getHeight_0 (aref l_bufferedImageArray l_index)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (/ l_ratio (float l_end))))))

    
(unless (fboundp 'jm_fudge_2) (cl-defgeneric jm_fudge_2 (this p1 p2)))
(cl-defmethod jm_fudge_2 ((this ImagesRatioUtil) l_bufferedImage l_ratio)
  (let (l_imageRatio l_point l_newHeight l_newWidth l_commonLabels l_newBufferedImage l_g l_firstColumnBufferedImage l_lastColumnBufferedImage l_index l_firstRowBufferedImage l_lastRowBufferedImage)
    (cl-block jreturn
        (setf l_imageRatio (/ (float (jm_getWidth_0 l_bufferedImage)) (float (jm_getHeight_0 l_bufferedImage))))
        (setf l_point (Point.jnew_0))
        (setf l_newHeight (jm_getHeight_0 l_bufferedImage))
        (setf l_newWidth (jm_getWidth_0 l_bufferedImage))
        (if (> l_ratio l_imageRatio)
            (progn
            (setf l_newWidth (JR.i32 (* (float (jm_getHeight_0 l_bufferedImage)) l_ratio)))
            (setf (slot-value l_point 'f_x) (JR.idiv (JR.i32 (- l_newWidth (jm_getWidth_0 l_bufferedImage))) 2)))
            (progn
            (setf l_newHeight (JR.i32 (/ (float (jm_getWidth_0 l_bufferedImage)) l_ratio)))
            (setf (slot-value l_point 'f_y) (JR.idiv (JR.i32 (- l_newHeight (jm_getHeight_0 l_bufferedImage))) 2))))
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (slot-value l_commonLabels 'f_WIDTH_LABEL) (JR.str (jm_getWidth_0 l_bufferedImage))) " newWidth: ") (JR.str l_newWidth)) (slot-value l_commonLabels 'f_HEIGHT_LABEL)) (JR.str (jm_getHeight_0 l_bufferedImage))) " newHeight: ") (JR.str l_newHeight)) " needed ratio: ") (JR.float (/ (float l_newWidth) (float l_newHeight)))) this "fudge")
        (setf l_newBufferedImage (jm_create_2 (JR.lexicalField this 'f_imageUtil) l_newWidth l_newHeight))
        (setf l_g (jm_createGraphics_0 l_newBufferedImage))
        (if (> (slot-value l_point 'f_x) 0)
            (progn
            (setf l_firstColumnBufferedImage (jm_getSubimage_4 l_bufferedImage 0 0 1 (jm_getHeight_0 l_bufferedImage)))
            (setf l_lastColumnBufferedImage (jm_getSubimage_4 l_bufferedImage (JR.i32 (- (jm_getWidth_0 l_bufferedImage) 1)) 0 1 (jm_getHeight_0 l_bufferedImage)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Draw some columns to fill in gap" this "fudge")
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (slot-value l_point 'f_x))
                    (cl-block jcontinue
                (jm_drawImage_4 l_g l_firstColumnBufferedImage l_index 0 nil)
                (jm_drawImage_4 l_g l_lastColumnBufferedImage (JR.i32 (- l_newWidth l_index)) 0 nil))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (if (> (slot-value l_point 'f_y) 0)
            (progn
            (setf l_firstRowBufferedImage (jm_getSubimage_4 l_bufferedImage 0 0 (jm_getWidth_0 l_bufferedImage) 1))
            (setf l_lastRowBufferedImage (jm_getSubimage_4 l_bufferedImage 0 (JR.i32 (- (jm_getHeight_0 l_bufferedImage) 1)) (jm_getWidth_0 l_bufferedImage) 1))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Draw some rows to fill in gap" this "fudge")
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (slot-value l_point 'f_y))
                    (cl-block jcontinue
                (jm_drawImage_4 l_g l_firstRowBufferedImage 0 l_index nil)
                (jm_drawImage_4 l_g l_lastRowBufferedImage 0 (JR.i32 (- l_newHeight l_index)) nil))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (jm_drawImage_6 l_g l_bufferedImage (slot-value l_point 'f_x) (slot-value l_point 'f_y) (jm_getWidth_0 l_bufferedImage) (jm_getHeight_0 l_bufferedImage) nil)
        (cl-return-from jreturn l_newBufferedImage))))

    
(unless (fboundp 'jm_fudge_3) (cl-defgeneric jm_fudge_3 (this p1 p2 p3)))
(cl-defmethod jm_fudge_3 ((this ImagesRatioUtil) l_bufferedImageArray l_totalImages l_ratio)
  (let (l_end l_fudgedBufferedImageArray l_index)
    (cl-block jreturn
        (setf l_end l_totalImages)
        (if (< (length l_bufferedImageArray) l_totalImages)
            (progn
            (setf l_end (length l_bufferedImageArray))))
        (setf l_fudgedBufferedImageArray (JR.newArray nil l_end))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_end)
                (cl-block jcontinue
            (setf (aref l_fudgedBufferedImageArray l_index) (jm_fudge_2 this (aref l_bufferedImageArray l_index) l_ratio)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_fudgedBufferedImageArray))))


(JR.classPackage "ImagesRatioUtil" "org.allbinary.media.image")

