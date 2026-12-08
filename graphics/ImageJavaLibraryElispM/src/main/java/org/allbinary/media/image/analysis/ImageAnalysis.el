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
;;;; package org.allbinary.media.image.analysis

(defclass ImageAnalysis (JObject)
  ((f_logUtil :initform nil)))

(defvar ImageAnalysis.jcell_instance :jnone)
(defun ImageAnalysis.jstatic_instance ()
  (when (eq ImageAnalysis.jcell_instance :jnone) (setq ImageAnalysis.jcell_instance nil) (setq ImageAnalysis.jcell_instance (ImageAnalysis.jnew_0)))
  ImageAnalysis.jcell_instance)
(defun ImageAnalysis.jset_instance (value) (setq ImageAnalysis.jcell_instance value))
(gv-define-simple-setter ImageAnalysis.jstatic_instance ImageAnalysis.jset_instance)

    
(defun ImageAnalysis.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageAnalysis.jstatic_instance)))))

    
(defun ImageAnalysis.jnew_0 ()
  (let ((this (make-instance 'ImageAnalysis)))
    (ImageAnalysis.jinit_0 this)
    this))

(defun ImageAnalysis.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this ImageAnalysis) (l_bufferedImageArray vector) (l_colorRangeInterface t))
  (let (l_commonStrings l_imageAnalysisResultsArray l_index)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START) (jm_toString_0 l_colorRangeInterface)) this (slot-value l_commonStrings 'f_PROCESS))
        (setf l_imageAnalysisResultsArray (JR.newArray nil (length l_bufferedImageArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_bufferedImageArray))
                (cl-block jcontinue
            (setf (aref l_imageAnalysisResultsArray l_index) (ImageAnalysis.jm_process_2 (aref l_bufferedImageArray l_index) l_colorRangeInterface)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_imageAnalysisResultsArray))))

    
(unless (fboundp 'ImageAnalysis.jm_process_2) (cl-defgeneric ImageAnalysis.jm_process_2 (p1 p2)))
(cl-defmethod ImageAnalysis.jm_process_2 ((l_bufferedImage t) (l_colorRangeInterface t))
  (let (l_imageAnalysisResults l_redTotal l_greenTotal l_blueTotal l_keyInteger l_colorCacheable l_color l_indexX l_indexY l_totalPixels l_colorAverage)
    (cl-block jreturn
        (setf l_imageAnalysisResults (ImageAnalysisResults.jnew_0))
        (setf l_redTotal 0)
        (setf l_greenTotal 0)
        (setf l_blueTotal 0)
        (progn
            (setf l_indexY 0)
            (cl-block jbreak (while (< l_indexY (jm_getHeight_0 l_bufferedImage))
                (cl-block jcontinue
            (progn
                (setf l_indexX 0)
                (cl-block jbreak (while (< l_indexX (jm_getWidth_0 l_bufferedImage))
                    (cl-block jcontinue
                (setf l_keyInteger (JR.str (jm_getRGB_2 l_bufferedImage l_indexX l_indexY)))
                (setf l_colorCacheable (jm_get_1 (ColorCacheFactory.jm_getInstance_0) l_keyInteger))
                (setf l_color (jm_getColor_0 l_colorCacheable))
                (ImageAnalysis.jm_processColorRangeResults_3 l_imageAnalysisResults l_colorRangeInterface l_color)
                (ImageAnalysis.jm_processImageColorResults_3 (jm_getImageColorResults_0 l_imageAnalysisResults) l_colorRangeInterface l_color)
                (setf l_redTotal (JR.i64 (+ l_redTotal (JR.i64 (jm_getRed_0 l_color)))))
                (setf l_greenTotal (JR.i64 (+ l_greenTotal (JR.i64 (jm_getGreen_0 l_color)))))
                (setf l_blueTotal (JR.i64 (+ l_blueTotal (JR.i64 (jm_getBlue_0 l_color))))))
                    (setf l_indexX (JR.i32 (+ l_indexX 1)))))))
                (setf l_indexY (JR.i32 (+ l_indexY 1))))))
        (setf l_totalPixels (jm_getTotalPixelsChecked_0 (jm_getImageColorRangeResults_0 l_imageAnalysisResults)))
        (setf l_colorAverage (jm_getColorAverage_0 (jm_getImageColorResults_0 l_imageAnalysisResults)))
        (jm_setAvgRed_1 l_colorAverage (/ (float l_redTotal) (float l_totalPixels)))
        (jm_setAvgGreen_1 l_colorAverage (/ (float l_greenTotal) (float l_totalPixels)))
        (jm_setAvgBlue_1 l_colorAverage (/ (float l_blueTotal) (float l_totalPixels)))
        (cl-return-from jreturn l_imageAnalysisResults))))

    
(defun ImageAnalysis.jm_processColorRangeResults_3 (l_imageAnalysisResults l_colorRangeInterface l_color)
  (let ()
    (cl-block jreturn
        (if (jm_isInRange_1 l_colorRangeInterface l_color)
            (progn
            (jm_addMatchingPixelsChecked_0 (jm_getImageColorRangeResults_0 l_imageAnalysisResults)))
            (progn
            nil))
        (jm_addTotalPixelsChecked_0 (jm_getImageColorRangeResults_0 l_imageAnalysisResults)))))

    
(defun ImageAnalysis.jm_processImageColorResults_3 (l_imageColorResults l_colorRangeInterface l_color)
  (let ()
    (cl-block jreturn
        (if (< (jm_getRed_0 l_color) (jm_getMinRed_0 (jm_getColorRange_0 l_imageColorResults)))
            (progn
            (jm_setMinRed_1 (jm_getColorRange_0 l_imageColorResults) (jm_getRed_0 l_color))))
        (if (< (jm_getGreen_0 l_color) (jm_getMinGreen_0 (jm_getColorRange_0 l_imageColorResults)))
            (progn
            (jm_setMinGreen_1 (jm_getColorRange_0 l_imageColorResults) (jm_getGreen_0 l_color))))
        (if (< (jm_getBlue_0 l_color) (jm_getMinBlue_0 (jm_getColorRange_0 l_imageColorResults)))
            (progn
            (jm_setMinBlue_1 (jm_getColorRange_0 l_imageColorResults) (jm_getBlue_0 l_color))))
        (if (> (jm_getRed_0 l_color) (jm_getMaxRed_0 (jm_getColorRange_0 l_imageColorResults)))
            (progn
            (jm_setMaxRed_1 (jm_getColorRange_0 l_imageColorResults) (jm_getRed_0 l_color))))
        (if (> (jm_getGreen_0 l_color) (jm_getMaxGreen_0 (jm_getColorRange_0 l_imageColorResults)))
            (progn
            (jm_setMaxGreen_1 (jm_getColorRange_0 l_imageColorResults) (jm_getGreen_0 l_color))))
        (if (> (jm_getBlue_0 l_color) (jm_getMaxBlue_0 (jm_getColorRange_0 l_imageColorResults)))
            (progn
            (jm_setMaxBlue_1 (jm_getColorRange_0 l_imageColorResults) (jm_getBlue_0 l_color)))))))


(JR.classPackage "ImageAnalysis" "org.allbinary.media.image.analysis")

