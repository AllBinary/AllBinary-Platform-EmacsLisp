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
;;;; package org.allbinary.media.image.search

(defclass ImageComparisonSearch (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_isSameHeight :initform nil)
   (f_isSameWidth :initform nil)
   (f_pixelsThatMatch :initform 0)
   (f_pixelsIgnored :initform 0)
   (f_imageHeight :initform 0)
   (f_imageWidth :initform 0)
   (f_tolerance :initform 0)
   (f_nonMatchingPixelVector :initform nil)
   (f_bufferedImages :initform nil)
   (f_matchingPercent :initform 0.0)))

    
(defun ImageComparisonSearch.jnew_3 (l_bufferedImage l_bufferedImage2 l_tolerance)
  (let ((this (make-instance 'ImageComparisonSearch)))
    (ImageComparisonSearch.jinit_3 this l_bufferedImage l_bufferedImage2 l_tolerance)
    this))

(defun ImageComparisonSearch.jinit_3 (this l_bufferedImage l_bufferedImage2 l_tolerance)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_matchingPercent) (float (JR.i32 (- 1))))
  (let (l_imageUtil)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_nonMatchingPixelVector) (BasicArrayListD.jnew_0))
        (jm_setBufferedImages_1 this (JR.newArray nil 2))
        (setf (aref (jm_getBufferedImages_0 this) 0) l_bufferedImage)
        (setf (aref (jm_getBufferedImages_0 this) 1) l_bufferedImage2)
        (setf (JR.lexicalField this 'f_imageHeight) (jm_getHeight_0 l_bufferedImage))
        (setf (JR.lexicalField this 'f_imageWidth) (jm_getWidth_0 l_bufferedImage))
        (if (/= (jm_getHeight_0 l_bufferedImage) (jm_getHeight_0 l_bufferedImage2))
            (progn
            (setf (JR.lexicalField this 'f_isSameHeight) nil)
            (if (> (JR.lexicalField this 'f_imageHeight) (jm_getHeight_0 l_bufferedImage2))
                (progn
                (setf (JR.lexicalField this 'f_imageHeight) (jm_getHeight_0 l_bufferedImage2)))))
            (progn
            (setf (JR.lexicalField this 'f_isSameHeight) t)))
        (if (/= (jm_getWidth_0 l_bufferedImage) (jm_getWidth_0 l_bufferedImage2))
            (progn
            (setf (JR.lexicalField this 'f_isSameWidth) nil)
            (if (> (JR.lexicalField this 'f_imageWidth) (jm_getWidth_0 l_bufferedImage2))
                (progn
                (setf (JR.lexicalField this 'f_imageWidth) (jm_getWidth_0 l_bufferedImage2)))))
            (progn
            (setf (JR.lexicalField this 'f_isSameWidth) t)))
        (if (or (not (JR.lexicalField this 'f_isSameWidth)) (not (JR.lexicalField this 'f_isSameHeight)))
            (progn
            (setf l_imageUtil (ImageUtil.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Images were not the same size? Most likely a resolution change." this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "1: " (jm_toString_1 l_imageUtil l_bufferedImage)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "2: " (jm_toString_1 l_imageUtil l_bufferedImage2)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_getMatchingPercent_0) (cl-defgeneric jm_getMatchingPercent_0 (this)))
(cl-defmethod jm_getMatchingPercent_0 ((this ImageComparisonSearch))
  (let ()
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_matchingPercent) (float (JR.i32 (- 1))))
            (progn
            (setf (JR.lexicalField this 'f_matchingPercent) (/ (float (JR.lexicalField this 'f_pixelsThatMatch)) (float (JR.i32 (* (JR.lexicalField this 'f_imageWidth) (JR.lexicalField this 'f_imageHeight))))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_matchingPercent)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this ImageComparisonSearch) l_pixel)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_nonMatchingPixelVector) l_pixel))))

    
(unless (fboundp 'jm_getNonMatchingPixelVector_0) (cl-defgeneric jm_getNonMatchingPixelVector_0 (this)))
(cl-defmethod jm_getNonMatchingPixelVector_0 ((this ImageComparisonSearch))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_nonMatchingPixelVector)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ImageComparisonSearch))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "ImageComparisonInfo: " " Number Of Matching Pixels: ") (JR.str (JR.lexicalField this 'f_pixelsThatMatch))) (JR.unescape "\\nNumber Of Non-Matching Pixels: ")) (JR.str (jm_size_0 (jm_getNonMatchingPixelVector_0 this)))) (JR.unescape "\\nNumber Of Pixels Ignored: ")) (JR.str (JR.lexicalField this 'f_pixelsIgnored))) (JR.unescape "\\nMatching Percentage: ")) (JR.float (jm_getMatchingPercent_0 this)))))))

    
(unless (fboundp 'jm_getBufferedImages_0) (cl-defgeneric jm_getBufferedImages_0 (this)))
(cl-defmethod jm_getBufferedImages_0 ((this ImageComparisonSearch))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_bufferedImages)))))

    
(unless (fboundp 'jm_setBufferedImages_1) (cl-defgeneric jm_setBufferedImages_1 (this p1)))
(cl-defmethod jm_setBufferedImages_1 ((this ImageComparisonSearch) l_bufferedImages)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_bufferedImages) l_bufferedImages))))

    
(unless (fboundp 'jm_getTolerance_0) (cl-defgeneric jm_getTolerance_0 (this)))
(cl-defmethod jm_getTolerance_0 ((this ImageComparisonSearch))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tolerance)))))

    
(unless (fboundp 'jm_setTolerance_1) (cl-defgeneric jm_setTolerance_1 (this p1)))
(cl-defmethod jm_setTolerance_1 ((this ImageComparisonSearch) l_tolerance)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tolerance) l_tolerance))))


(JR.classPackage "ImageComparisonSearch" "org.allbinary.media.image.search")

