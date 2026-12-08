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

(defclass ImageComparatorConstraintsInterface (JObject)
  ())

(defun ImageComparatorConstraintsInterface.jnew_0 ()
  (let ((this (make-instance 'ImageComparatorConstraintsInterface)))
    (ImageComparatorConstraintsInterface.jinit_0 this)
    this))

(defun ImageComparatorConstraintsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getMaxNonMatchingPixelDeltas_0) (cl-defgeneric jm_getMaxNonMatchingPixelDeltas_0 (this)))
(cl-defmethod jm_getMaxNonMatchingPixelDeltas_0 ((this ImageComparatorConstraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxNonMatchingPixelDeltas")))

    
(JR.defmethod jm_isCollisionWithAvoidRectangles_1 ((this ImageComparatorConstraintsInterface) l_rectangle)
  (JR.overload (list
    (list (lambda ( l_rectangle) (JR.throw (JR.newException "AbstractMethodError" "isCollisionWithAvoidRectangles"))) (list "L:Rectangle"))
    (list (lambda ( l_point) (JR.throw (JR.newException "AbstractMethodError" "isCollisionWithAvoidRectangles"))) (list "L:GPoint"))) l_rectangle))

    
    
(unless (fboundp 'jm_isColorAllowed_3) (cl-defgeneric jm_isColorAllowed_3 (this p1 p2 p3)))
(cl-defmethod jm_isColorAllowed_3 ((this ImageComparatorConstraintsInterface) l_frame l_point l_color)
  (JR.throw (JR.newException "AbstractMethodError" "isColorAllowed")))

    
(unless (fboundp 'jm_isImageValid_1) (cl-defgeneric jm_isImageValid_1 (this p1)))
(cl-defmethod jm_isImageValid_1 ((this ImageComparatorConstraintsInterface) l_bufferedImage)
  (JR.throw (JR.newException "AbstractMethodError" "isImageValid")))

    
(unless (fboundp 'jm_isFrameAllowed_1) (cl-defgeneric jm_isFrameAllowed_1 (this p1)))
(cl-defmethod jm_isFrameAllowed_1 ((this ImageComparatorConstraintsInterface) l_frame)
  (JR.throw (JR.newException "AbstractMethodError" "isFrameAllowed")))


(JR.classPackage "ImageComparatorConstraintsInterface" "org.allbinary.media.image.comparison")

