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
;;;; package org.allbinary.input.automation.module

(defclass ImageComparatorConstraints (JObject)
  ((f_logUtil :initform nil)
   (f_avoidVector :initform nil)
   (f_maxNonMatchingPixelDeltas :initform 0)
   (f_doImageComparisonEveryNthFrame :initform 0)))

(JR.registerInterfaces (quote ImageComparatorConstraints) (quote (ImageComparatorConstraintsInterface )))

    
(defun ImageComparatorConstraints.jnew_1 (l_doImageComparisonEveryNthFrame)
  (let ((this (make-instance 'ImageComparatorConstraints)))
    (ImageComparatorConstraints.jinit_1 this l_doImageComparisonEveryNthFrame)
    this))

(defun ImageComparatorConstraints.jinit_1 (this l_doImageComparisonEveryNthFrame)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_doImageComparisonEveryNthFrame) l_doImageComparisonEveryNthFrame)
        (jm_setAvoidVector_1 this (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_getAvoidVector_0) (cl-defgeneric jm_getAvoidVector_0 (this)))
(cl-defmethod jm_getAvoidVector_0 ((this ImageComparatorConstraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_avoidVector)))))

    
(unless (fboundp 'jm_isColorAllowed_3) (cl-defgeneric jm_isColorAllowed_3 (this p1 p2 p3)))
(cl-defmethod jm_isColorAllowed_3 ((this ImageComparatorConstraints) l_frame l_point l_color)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(JR.defmethod jm_isCollisionWithAvoidRectangles_1 ((this ImageComparatorConstraints) l_rectangle)
  (JR.overload (list
    (list (lambda ( l_rectangle) 
  (let (l_isCollsionWithAvoidRectangles l_avoidVector l_size l_avoidRectangle l_index)
    (cl-block jreturn
        (setf l_isCollsionWithAvoidRectangles nil)
        (setf l_avoidVector (jm_getAvoidVector_0 this))
        (setf l_size (jm_size_0 l_avoidVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_avoidRectangle (jm_get_1 l_avoidVector l_index))
            (if (RectangleCollisionUtil.jm_isCollision_2 l_avoidRectangle l_rectangle)
                (progn
                (setf l_isCollsionWithAvoidRectangles t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_isCollsionWithAvoidRectangles)))) (list "L:Rectangle"))
    (list (lambda ( l_point) 
  (let (l_isCollsionWithAvoidRectangles l_avoidVector l_size l_avoidRectangle l_index)
    (cl-block jreturn
        (setf l_isCollsionWithAvoidRectangles nil)
        (setf l_avoidVector (jm_getAvoidVector_0 this))
        (setf l_size (jm_size_0 l_avoidVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_avoidRectangle (jm_get_1 l_avoidVector l_index))
            (if (RectangleCollisionUtil.jm_isCollision_2 l_avoidRectangle l_point)
                (progn
                (setf l_isCollsionWithAvoidRectangles t)
                (cl-return-from jbreak))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_isCollsionWithAvoidRectangles)))) (list "L:GPoint"))) l_rectangle))

    
    
(unless (fboundp 'jm_setAvoidVector_1) (cl-defgeneric jm_setAvoidVector_1 (this p1)))
(cl-defmethod jm_setAvoidVector_1 ((this ImageComparatorConstraints) l_avoidVector)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_avoidVector) l_avoidVector))))

    
(unless (fboundp 'jm_getMaxNonMatchingPixelDeltas_0) (cl-defgeneric jm_getMaxNonMatchingPixelDeltas_0 (this)))
(cl-defmethod jm_getMaxNonMatchingPixelDeltas_0 ((this ImageComparatorConstraints))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxNonMatchingPixelDeltas)))))

    
(unless (fboundp 'jm_setMaxNonMatchingPixelDeltas_1) (cl-defgeneric jm_setMaxNonMatchingPixelDeltas_1 (this p1)))
(cl-defmethod jm_setMaxNonMatchingPixelDeltas_1 ((this ImageComparatorConstraints) l_maxNonMatchingPixelDeltas)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxNonMatchingPixelDeltas) l_maxNonMatchingPixelDeltas))))

    
(unless (fboundp 'jm_isFrameAllowed_1) (cl-defgeneric jm_isFrameAllowed_1 (this p1)))
(cl-defmethod jm_isFrameAllowed_1 ((this ImageComparatorConstraints) l_frame)
  (let (l_remainder)
    (cl-block jreturn
        (setf l_remainder (JR.rem (JR.i32 (+ l_frame 1)) (JR.lexicalField this 'f_doImageComparisonEveryNthFrame)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat " Frame: " (JR.str l_frame)) " remainder: ") (JR.str l_remainder)) " this.doImageComparisonEveryNthFrame: ") (JR.str (JR.lexicalField this 'f_doImageComparisonEveryNthFrame))) this "isCollisionWithAvoidRectangles")
        (if (= l_remainder 0)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isImageValid_1) (cl-defgeneric jm_isImageValid_1 (this p1)))
(cl-defmethod jm_isImageValid_1 ((this ImageComparatorConstraints) l_bufferedImage)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this ImageComparatorConstraints))
  (let (l_avoidVector l_size l_avoidRectangle l_index)
    (cl-block jreturn
        (setf l_avoidVector (jm_getAvoidVector_0 this))
        (setf l_size (jm_size_0 l_avoidVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_avoidRectangle (jm_get_1 l_avoidVector l_index))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Avoid Rectangle: " (JR.str l_avoidRectangle)) this "log"))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "ImageComparatorConstraints" "ImageComparatorConstraintsInterface")


(JR.classPackage "ImageComparatorConstraints" "org.allbinary.input.automation.module")

