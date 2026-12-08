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
;;;; package org.allbinary.media.image.comparison.motion

(defclass AllMotionRectangles (MotionRectangles)
  ())

(defvar AllMotionRectangles.jcell_NAME :jnone)
(defun AllMotionRectangles.jstatic_NAME ()
  (when (eq AllMotionRectangles.jcell_NAME :jnone) (setq AllMotionRectangles.jcell_NAME nil) (setq AllMotionRectangles.jcell_NAME "allMotionRectangles_"))
  AllMotionRectangles.jcell_NAME)
(defun AllMotionRectangles.jset_NAME (value) (setq AllMotionRectangles.jcell_NAME value))
(gv-define-simple-setter AllMotionRectangles.jstatic_NAME AllMotionRectangles.jset_NAME)

    
(defun AllMotionRectangles.jnew_1 (l_imageComparisonResult)
  (let ((this (make-instance 'AllMotionRectangles)))
    (AllMotionRectangles.jinit_1 this l_imageComparisonResult)
    this))

(defun AllMotionRectangles.jinit_1 (this l_imageComparisonResult)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MotionRectangles" 2 this (AllMotionRectangles.jstatic_NAME) l_imageComparisonResult) nil)
        (jm_createMotionRectangles_1 this l_imageComparisonResult)))
  this)

    
(unless (fboundp 'jm_createMotionRectangles_1) (cl-defgeneric jm_createMotionRectangles_1 (this p1)))
(cl-defmethod jm_createMotionRectangles_1 ((this AllMotionRectangles) l_imageComparisonInfo)
  (let (l_vector l_size l_pixelDelta l_index)
    (cl-block jreturn
        (setf l_vector (jm_getNonMatchingPixelVector_0 l_imageComparisonInfo))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_pixelDelta (jm_get_1 l_vector l_index))
            (jm_addPixelDeltaToAMotionRectangle_1 this l_pixelDelta))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_addPixelDeltaToExistingMotionRectangle_1) (cl-defgeneric jm_addPixelDeltaToExistingMotionRectangle_1 (this p1)))
(cl-defmethod jm_addPixelDeltaToExistingMotionRectangle_1 ((this AllMotionRectangles) l_pixelDelta)
  (let (l_vector l_size l_motionRectangle l_newWidth l_newHeight l_index)
    (cl-block jreturn
        (setf l_vector (jm_getVector_0 this))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_motionRectangle (jm_get_1 l_vector l_index))
            (if (jm_shouldPixelDeltaPartOfMotionRectangle_2 this l_motionRectangle l_pixelDelta)
                (progn
                (setf l_newWidth (JR.i32 (- (jm_getX_0 (jm_getPoint_0 l_pixelDelta)) (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_x))))
                (setf l_newHeight (JR.i32 (- (jm_getY_0 (jm_getPoint_0 l_pixelDelta)) (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_y))))
                (if (< l_newWidth (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_width))
                    (progn
                    (setf l_newWidth (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_width))))
                (if (< l_newHeight (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_height))
                    (progn
                    (setf l_newHeight (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_height))))
                (jm_setSize_2 (jm_getRectangle_0 l_motionRectangle) l_newWidth l_newHeight)
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_addPixelDeltaToAMotionRectangle_1) (cl-defgeneric jm_addPixelDeltaToAMotionRectangle_1 (this p1)))
(cl-defmethod jm_addPixelDeltaToAMotionRectangle_1 ((this AllMotionRectangles) l_pixelDelta)
  (let (l_newRectangle l_motionRectangle)
    (cl-block jreturn
        (if (not (jm_addPixelDeltaToExistingMotionRectangle_1 this l_pixelDelta))
            (progn
            (setf l_newRectangle (Rectangle.jnew_4 (jm_getX_0 (jm_getPoint_0 l_pixelDelta)) (jm_getY_0 (jm_getPoint_0 l_pixelDelta)) 1 1))
            (setf l_motionRectangle (MotionRectangle.jnew_1 l_newRectangle))
            (jm_add_1 (jm_getPixelDeltaVector_0 l_motionRectangle) l_pixelDelta)
            (jm_add_1 (jm_getVector_0 this) l_motionRectangle))))))

    
(unless (fboundp 'jm_shouldPixelDeltaPartOfMotionRectangle_2) (cl-defgeneric jm_shouldPixelDeltaPartOfMotionRectangle_2 (this p1 p2)))
(cl-defmethod jm_shouldPixelDeltaPartOfMotionRectangle_2 ((this AllMotionRectangles) l_motionRectangle l_pixelDelta)
  (let (l_isPixelLeftOfTheRectangle)
    (cl-block jreturn
        (setf l_isPixelLeftOfTheRectangle nil)
        (if (> (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_y) (jm_getY_0 (jm_getPoint_0 l_pixelDelta)))
            (progn
            (JR.throw (JR.newException "Exception" "PixelAboveTheRectangle"))))
        (if (> (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_x) (jm_getX_0 (jm_getPoint_0 l_pixelDelta)))
            (progn
            (setf l_isPixelLeftOfTheRectangle t)))
        (if (not l_isPixelLeftOfTheRectangle)
            (progn
            (cl-return-from jreturn (jm_isPixelDeltaLikelyPartOfMotionRectangle_2 this l_motionRectangle l_pixelDelta))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isPixelDeltaLikelyPartOfMotionRectangle_2) (cl-defgeneric jm_isPixelDeltaLikelyPartOfMotionRectangle_2 (this p1 p2)))
(cl-defmethod jm_isPixelDeltaLikelyPartOfMotionRectangle_2 ((this AllMotionRectangles) l_motionRectangle l_pixelDelta)
  (let (l_maxX l_maxY l_horizontalDistance l_verticalDistance)
    (cl-block jreturn
        (setf l_maxX (JR.i32 (+ (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_x) (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_width))))
        (setf l_maxY (JR.i32 (+ (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_y) (slot-value (jm_getRectangle_0 l_motionRectangle) 'f_height))))
        (setf l_horizontalDistance (JR.i32 (- (jm_getX_0 (jm_getPoint_0 l_pixelDelta)) l_maxX)))
        (setf l_verticalDistance (JR.i32 (- (jm_getY_0 (jm_getPoint_0 l_pixelDelta)) l_maxY)))
        (if (and (< l_horizontalDistance (JR.lexicalField this 'f_MAX_PIXEL_DISTANCE_THRESHOLD)) (< l_verticalDistance (JR.lexicalField this 'f_MAX_PIXEL_DISTANCE_THRESHOLD)))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))
(JR.inheritStatics "AllMotionRectangles" "MotionRectangles")


(JR.classPackage "AllMotionRectangles" "org.allbinary.media.image.comparison.motion")

