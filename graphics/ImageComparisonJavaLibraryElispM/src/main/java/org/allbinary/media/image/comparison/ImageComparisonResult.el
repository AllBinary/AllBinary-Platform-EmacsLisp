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

(defclass ImageComparisonResult (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_bufferedImages :initform nil)
   (f_name :initform nil)
   (f_isSameHeight :initform nil)
   (f_isSameWidth :initform nil)
   (f_imageHeight :initform 0)
   (f_imageWidth :initform 0)
   (f_nonMatchingPixelVector :initform nil)
   (f_frameOne :initform nil)
   (f_frameTwo :initform nil)
   (f_pixelsThatMatch :initform 0)
   (f_pixelsIgnored :initform 0)
   (f_tolerance :initform 0)
   (f_matchingPercent :initform 0.0)))

    
(defun ImageComparisonResult.jnew_6 (l_name l_bufferedImage l_bufferedImage2 l_frameOne l_frameTwo l_tolerance)
  (let ((this (make-instance 'ImageComparisonResult)))
    (ImageComparisonResult.jinit_6 this l_name l_bufferedImage l_bufferedImage2 l_frameOne l_frameTwo l_tolerance)
    this))

(defun ImageComparisonResult.jinit_6 (this l_name l_bufferedImage l_bufferedImage2 l_frameOne l_frameTwo l_tolerance)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_bufferedImages) (JR.newArray nil 2))
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_matchingPercent) (float (JR.i32 (- 1))))
  (let (l_imageHeight l_imageWidth l_imageUtil)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_nonMatchingPixelVector) (BasicArrayListD.jnew_0))
        (setf (aref (JR.lexicalField this 'f_bufferedImages) 0) l_bufferedImage)
        (setf (aref (JR.lexicalField this 'f_bufferedImages) 1) l_bufferedImage2)
        (setf (JR.lexicalField this 'f_frameOne) l_frameOne)
        (setf (JR.lexicalField this 'f_frameTwo) l_frameTwo)
        (jm_setTolerance_1 this 0)
        (setf l_imageHeight (jm_getHeight_0 l_bufferedImage))
        (setf l_imageWidth (jm_getWidth_0 l_bufferedImage))
        (if (/= (jm_getHeight_0 l_bufferedImage) (jm_getHeight_0 l_bufferedImage2))
            (progn
            (setf (JR.lexicalField this 'f_isSameHeight) nil)
            (if (> l_imageHeight (jm_getHeight_0 l_bufferedImage2))
                (progn
                (setf l_imageHeight (jm_getHeight_0 l_bufferedImage2)))))
            (progn
            (setf (JR.lexicalField this 'f_isSameHeight) t)))
        (if (/= (jm_getWidth_0 l_bufferedImage) (jm_getWidth_0 l_bufferedImage2))
            (progn
            (setf (JR.lexicalField this 'f_isSameWidth) nil)
            (if (> l_imageWidth (jm_getWidth_0 l_bufferedImage2))
                (progn
                (setf l_imageWidth (jm_getWidth_0 l_bufferedImage2)))))
            (progn
            (setf (JR.lexicalField this 'f_isSameWidth) t)))
        (setf (JR.lexicalField this 'f_imageWidth) l_imageWidth)
        (setf (JR.lexicalField this 'f_imageHeight) l_imageHeight)
        (if (or (not (JR.lexicalField this 'f_isSameWidth)) (not (JR.lexicalField this 'f_isSameHeight)))
            (progn
            (setf l_imageUtil (ImageUtil.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Images were not the same size? Most likely a resolution change." this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "1: " (jm_toString_1 l_imageUtil l_bufferedImage)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "2: " (jm_toString_1 l_imageUtil l_bufferedImage2)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_getMatchingPercent_0) (cl-defgeneric jm_getMatchingPercent_0 (this)))
(cl-defmethod jm_getMatchingPercent_0 ((this ImageComparisonResult))
  (let ()
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_matchingPercent) (float (JR.i32 (- 1))))
            (progn
            (setf (JR.lexicalField this 'f_matchingPercent) (/ (float (JR.lexicalField this 'f_pixelsThatMatch)) (float (JR.i32 (* (JR.lexicalField this 'f_imageWidth) (JR.lexicalField this 'f_imageHeight))))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_matchingPercent)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this ImageComparisonResult) l_pixel)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_nonMatchingPixelVector) l_pixel))))

    
(unless (fboundp 'jm_getNonMatchingPixelVector_0) (cl-defgeneric jm_getNonMatchingPixelVector_0 (this)))
(cl-defmethod jm_getNonMatchingPixelVector_0 ((this ImageComparisonResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_nonMatchingPixelVector)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ImageComparisonResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_appendfloat_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "ImageComparisonInfo: ") (JR.lexicalField this 'f_name)) " Number Of Matching Pixels: ") (JR.lexicalField this 'f_pixelsThatMatch)) (JR.unescape "\\nNumber Of Non-Matching Pixels: ")) (jm_size_0 (jm_getNonMatchingPixelVector_0 this))) (JR.unescape "\\nNumber Of Pixels Ignored: ")) (JR.lexicalField this 'f_pixelsIgnored)) (JR.unescape "\\nMatching Percentage: ")) (jm_getMatchingPercent_0 this)))))))

    
(unless (fboundp 'jm_getBufferedImages_0) (cl-defgeneric jm_getBufferedImages_0 (this)))
(cl-defmethod jm_getBufferedImages_0 ((this ImageComparisonResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_bufferedImages)))))

    
(unless (fboundp 'jm_getTolerance_0) (cl-defgeneric jm_getTolerance_0 (this)))
(cl-defmethod jm_getTolerance_0 ((this ImageComparisonResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tolerance)))))

    
(unless (fboundp 'jm_setTolerance_1) (cl-defgeneric jm_setTolerance_1 (this p1)))
(cl-defmethod jm_setTolerance_1 ((this ImageComparisonResult) l_tolerance)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tolerance) l_tolerance))))

    
(unless (fboundp 'jm_getFrameOne_0) (cl-defgeneric jm_getFrameOne_0 (this)))
(cl-defmethod jm_getFrameOne_0 ((this ImageComparisonResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frameOne)))))

    
(unless (fboundp 'jm_getFrameTwo_0) (cl-defgeneric jm_getFrameTwo_0 (this)))
(cl-defmethod jm_getFrameTwo_0 ((this ImageComparisonResult))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frameTwo)))))


(JR.classPackage "ImageComparisonResult" "org.allbinary.media.image.comparison")

