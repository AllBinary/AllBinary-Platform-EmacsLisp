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
;;;; package org.allbinary.media.image.comparison

(defclass ChangedPixelsUtil (JObject)
  ())

(defvar ChangedPixelsUtil.jcell_START_X :jnone)
(defun ChangedPixelsUtil.jstatic_START_X ()
  (when (eq ChangedPixelsUtil.jcell_START_X :jnone) (setq ChangedPixelsUtil.jcell_START_X 0) (setq ChangedPixelsUtil.jcell_START_X 0))
  ChangedPixelsUtil.jcell_START_X)
(defun ChangedPixelsUtil.jset_START_X (value) (setq ChangedPixelsUtil.jcell_START_X value))
(gv-define-simple-setter ChangedPixelsUtil.jstatic_START_X ChangedPixelsUtil.jset_START_X)

(defvar ChangedPixelsUtil.jcell_START_Y :jnone)
(defun ChangedPixelsUtil.jstatic_START_Y ()
  (when (eq ChangedPixelsUtil.jcell_START_Y :jnone) (setq ChangedPixelsUtil.jcell_START_Y 0) (setq ChangedPixelsUtil.jcell_START_Y 0))
  ChangedPixelsUtil.jcell_START_Y)
(defun ChangedPixelsUtil.jset_START_Y (value) (setq ChangedPixelsUtil.jcell_START_Y value))
(gv-define-simple-setter ChangedPixelsUtil.jstatic_START_Y ChangedPixelsUtil.jset_START_Y)

(defvar ChangedPixelsUtil.jcell_OFFSET :jnone)
(defun ChangedPixelsUtil.jstatic_OFFSET ()
  (when (eq ChangedPixelsUtil.jcell_OFFSET :jnone) (setq ChangedPixelsUtil.jcell_OFFSET 0) (setq ChangedPixelsUtil.jcell_OFFSET 0))
  ChangedPixelsUtil.jcell_OFFSET)
(defun ChangedPixelsUtil.jset_OFFSET (value) (setq ChangedPixelsUtil.jcell_OFFSET value))
(gv-define-simple-setter ChangedPixelsUtil.jstatic_OFFSET ChangedPixelsUtil.jset_OFFSET)

(defvar ChangedPixelsUtil.jcell_SCAN_SIZE :jnone)
(defun ChangedPixelsUtil.jstatic_SCAN_SIZE ()
  (when (eq ChangedPixelsUtil.jcell_SCAN_SIZE :jnone) (setq ChangedPixelsUtil.jcell_SCAN_SIZE 0) (setq ChangedPixelsUtil.jcell_SCAN_SIZE 0))
  ChangedPixelsUtil.jcell_SCAN_SIZE)
(defun ChangedPixelsUtil.jset_SCAN_SIZE (value) (setq ChangedPixelsUtil.jcell_SCAN_SIZE value))
(gv-define-simple-setter ChangedPixelsUtil.jstatic_SCAN_SIZE ChangedPixelsUtil.jset_SCAN_SIZE)

(defvar ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY :jnone)
(defun ChangedPixelsUtil.jstatic_CLEAR_INT_ARRAY ()
  (when (eq ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY :jnone) (setq ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY nil) (setq ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* 1800 1600))))))
  ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY)
(defun ChangedPixelsUtil.jset_CLEAR_INT_ARRAY (value) (setq ChangedPixelsUtil.jcell_CLEAR_INT_ARRAY value))
(gv-define-simple-setter ChangedPixelsUtil.jstatic_CLEAR_INT_ARRAY ChangedPixelsUtil.jset_CLEAR_INT_ARRAY)

    
(defun ChangedPixelsUtil.jnew_0 ()
  (let ((this (make-instance 'ChangedPixelsUtil)))
    (ChangedPixelsUtil.jinit_0 this)
    this))

(defun ChangedPixelsUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ChangedPixelsUtil.jm_generateBufferedImageChacheables_1 (l_imageComparisonInfo)
  (let (l_bufferedImageCacheables l_originalBufferedImage l_bufferedImageInfo l_poolInterface l_bufferedImageCacheable l_index l_vector l_size l_pixelDelta)
    (cl-block jreturn
        (setf l_bufferedImageCacheables nil)
        (setf l_originalBufferedImage (aref (jm_getBufferedImages_0 l_imageComparisonInfo) 0))
        (setf l_bufferedImageCacheables (JR.newArray nil 2))
        (setf l_bufferedImageInfo (BufferedImageInfoFactory.jm_getInstance_3 (slot-value l_imageComparisonInfo 'f_imageWidth) (slot-value l_imageComparisonInfo 'f_imageHeight) (jm_getType_0 l_originalBufferedImage)))
        (setf l_poolInterface (BufferedImagePoolSingleton.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_bufferedImageCacheables))
                (cl-block jcontinue
            (setf l_bufferedImageCacheable (jm_remove_1 l_poolInterface l_bufferedImageInfo))
            (setf (aref l_bufferedImageCacheables l_index) l_bufferedImageCacheable)
            (jm_setRGB_7 (jm_getBufferedImage_0 (aref l_bufferedImageCacheables l_index)) (ChangedPixelsUtil.jstatic_START_X) (ChangedPixelsUtil.jstatic_START_Y) (jm_getWidth_0 l_bufferedImageInfo) (jm_getHeight_0 l_bufferedImageInfo) (ChangedPixelsUtil.jstatic_CLEAR_INT_ARRAY) (ChangedPixelsUtil.jstatic_OFFSET) (ChangedPixelsUtil.jstatic_SCAN_SIZE)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_vector (jm_getNonMatchingPixelVector_0 l_imageComparisonInfo))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_pixelDelta (jm_get_1 l_vector l_index))
            (if (null (jm_getColorDelta_0 l_pixelDelta))
                (progn
                (JR.print "ColorDelta")
                (System.jm_exit_1 0)))
            (jm_setRGB_3 (jm_getBufferedImage_0 (aref l_bufferedImageCacheables 0)) (jm_getX_0 (jm_getPoint_0 l_pixelDelta)) (jm_getY_0 (jm_getPoint_0 l_pixelDelta)) (jm_getRgb1_0 (jm_getColorDelta_0 l_pixelDelta)))
            (jm_setRGB_3 (jm_getBufferedImage_0 (aref l_bufferedImageCacheables 1)) (jm_getX_0 (jm_getPoint_0 l_pixelDelta)) (jm_getY_0 (jm_getPoint_0 l_pixelDelta)) (jm_getRgb2_0 (jm_getColorDelta_0 l_pixelDelta))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_bufferedImageCacheables))))


(JR.classPackage "ChangedPixelsUtil" "org.allbinary.media.image.comparison")

