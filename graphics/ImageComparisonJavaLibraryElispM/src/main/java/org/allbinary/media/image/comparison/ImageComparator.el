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

(defclass ImageComparator (JObject)
  ((f_imageComparatorConstraintsInterface :initform nil)))

    
(defun ImageComparator.jnew_1 (l_imageComparatorConstraintsInterface)
  (let ((this (make-instance 'ImageComparator)))
    (ImageComparator.jinit_1 this l_imageComparatorConstraintsInterface)
    this))

(defun ImageComparator.jinit_1 (this l_imageComparatorConstraintsInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageComparatorConstraintsInterface) l_imageComparatorConstraintsInterface)))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this ImageComparator) l_imageComparisonInfo l_point)
  (let (l_isCollsionWithAvoidRectangles l_rgb1 l_rgb2 l_automaticCacheInterface l_colorInteger l_colorCacheable l_color l_colorInteger2 l_colorCacheable2 l_color2)
    (cl-block jreturn
        (setf l_isCollsionWithAvoidRectangles (jm_isCollisionWithAvoidRectangles_1 (JR.lexicalField this 'f_imageComparatorConstraintsInterface) l_point))
        (if (not l_isCollsionWithAvoidRectangles)
            (progn
            (setf l_rgb1 (jm_getRGB_2 (aref (jm_getBufferedImages_0 l_imageComparisonInfo) 0) (jm_getX_0 l_point) (jm_getY_0 l_point)))
            (setf l_rgb2 (jm_getRGB_2 (aref (jm_getBufferedImages_0 l_imageComparisonInfo) 1) (jm_getX_0 l_point) (jm_getY_0 l_point)))
            (setf l_automaticCacheInterface (ColorCacheFactory.jm_getInstance_0))
            (setf l_colorInteger (JR.str l_rgb1))
            (setf l_colorCacheable (jm_get_1 l_automaticCacheInterface l_colorInteger))
            (setf l_color (jm_getColor_0 l_colorCacheable))
            (setf l_colorInteger2 (JR.str l_rgb2))
            (setf l_colorCacheable2 (jm_get_1 l_automaticCacheInterface l_colorInteger))
            (setf l_color2 (jm_getColor_0 l_colorCacheable))
            (if (or (jm_isColorAllowed_3 (JR.lexicalField this 'f_imageComparatorConstraintsInterface) 0 l_point l_color) (jm_isColorAllowed_3 (JR.lexicalField this 'f_imageComparatorConstraintsInterface) 1 l_point l_color2))
                (progn
                (if (<= (abs (JR.i32 (- l_rgb1 l_rgb2))) (jm_getTolerance_0 l_imageComparisonInfo))
                    (progn
                    (setf (slot-value l_imageComparisonInfo 'f_pixelsThatMatch) (JR.i32 (+ (slot-value l_imageComparisonInfo 'f_pixelsThatMatch) 1))))
                    (progn
                    (jm_add_1 l_imageComparisonInfo (PixelDeltaFactory.jm_getInstance_4 (jm_getX_0 l_point) (jm_getY_0 l_point) l_rgb1 l_rgb2)))))))
            (progn
            (setf (slot-value l_imageComparisonInfo 'f_pixelsIgnored) (JR.i32 (+ (slot-value l_imageComparisonInfo 'f_pixelsIgnored) 1))))))))

    
(unless (fboundp 'jm_compare_5) (cl-defgeneric jm_compare_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_compare_5 ((this ImageComparator) l_bufferedImage1 l_bufferedImage2 l_frameOne l_frameTwo l_tolerance)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_compare_6 this l_bufferedImage1 l_bufferedImage2 l_frameOne l_frameTwo l_tolerance (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_compare_6) (cl-defgeneric jm_compare_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_compare_6 ((this ImageComparator) l_bufferedImage1 l_bufferedImage2 l_frameOne l_frameTwo l_tolerance l_name)
  (let (l_imageComparisonInfo l_indexX l_indexY)
    (cl-block jreturn
        (if (or (null l_bufferedImage1) (null l_bufferedImage2))
            (progn
            (JR.throw (JR.newException "Exception" "Input images must not be null."))))
        (setf l_imageComparisonInfo (ImageComparisonResult.jnew_6 l_name l_bufferedImage1 l_bufferedImage2 l_frameOne l_frameTwo l_tolerance))
        (progn
            (setf l_indexY 0)
            (cl-block jbreak (while (< l_indexY (slot-value l_imageComparisonInfo 'f_imageHeight))
                (cl-block jcontinue
            (progn
                (setf l_indexX 0)
                (cl-block jbreak (while (< l_indexX (slot-value l_imageComparisonInfo 'f_imageWidth))
                    (cl-block jcontinue
                (jm_process_2 this l_imageComparisonInfo (jm_createXY_2 (PointFactory.jm_getInstance_0) l_indexX l_indexY))
                (if (> (jm_size_0 (jm_getNonMatchingPixelVector_0 l_imageComparisonInfo)) (jm_getMaxNonMatchingPixelDeltas_0 (JR.lexicalField this 'f_imageComparatorConstraintsInterface)))
                    (progn
                    (cl-return-from jbreak))))
                    (setf l_indexX (JR.i32 (+ l_indexX 1)))))))
                (setf l_indexY (JR.i32 (+ l_indexY 1))))))
        (cl-return-from jreturn l_imageComparisonInfo))))


(JR.classPackage "ImageComparator" "org.allbinary.media.image.comparison")

