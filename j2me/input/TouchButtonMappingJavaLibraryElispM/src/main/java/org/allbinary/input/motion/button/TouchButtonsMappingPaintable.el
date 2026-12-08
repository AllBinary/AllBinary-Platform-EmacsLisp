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
;;;; package org.allbinary.input.motion.button

(defclass TouchButtonsMappingPaintable (Paintable)
  ((f_logUtil :initform nil)
   (f_foregroundColor :initform 0)
   (f_paintableTable :initform nil)
   (f_touchButtonLocationHelper :initform nil)))

    
(defun TouchButtonsMappingPaintable.jnew_1 (l_basicColor)
  (let ((this (make-instance 'TouchButtonsMappingPaintable)))
    (TouchButtonsMappingPaintable.jinit_1 this l_basicColor)
    this))

(defun TouchButtonsMappingPaintable.jinit_1 (this l_basicColor)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_paintableTable) (JR.newArray nil 0 0))
    (setf (slot-value this 'f_touchButtonLocationHelper) (TouchButtonLocationHelper.jnew_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_foregroundColor) (jm_intValue_0 l_basicColor))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this TouchButtonsMappingPaintable))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_paintableTable) (jm_createPaintableTable_0 this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "updateRectangle" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createPaintableTable_0) (cl-defgeneric jm_createPaintableTable_0 (this)))
(cl-defmethod jm_createPaintableTable_0 ((this TouchButtonsMappingPaintable))
  (let (l_totalColumns l_totalRows l_paintableTable l_cellPositionFactory l_commonButtons l_rowIndex l_index)
    (cl-block jreturn
        (setf l_totalColumns (jm_getTotalColumns_0 (JR.lexicalField this 'f_touchButtonLocationHelper)))
        (setf l_totalRows (jm_getTotalRows_0 (JR.lexicalField this 'f_touchButtonLocationHelper)))
        (setf l_paintableTable (JR.newArray nil l_totalColumns l_totalRows))
        (setf l_cellPositionFactory (CellPositionFactory.jm_getInstance_0))
        (setf l_commonButtons (CommonButtons.jm_getInstance_0))
        (progn
            (setf l_index (JR.i32 (- l_totalColumns 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (progn
                (setf l_rowIndex (JR.i32 (- l_totalRows 1)))
                (cl-block jbreak (while (>= l_rowIndex 0)
                    (cl-block jcontinue
                (setf (aref (aref (JR.lexicalField this 'f_paintableTable) l_index) l_rowIndex) (TouchButton.jm_createButton_6 (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_NONE) (TouchButtonBlankResource.jm_getInstance_0) (slot-value l_commonButtons 'f_NORMAL_BUTTON) (jm_getInstanceColRow_2 l_cellPositionFactory l_index l_rowIndex) (jm_getColumnsRemainderHalf_0 (JR.lexicalField this 'f_touchButtonLocationHelper)) (jm_getRowsRemainderHalf_0 (JR.lexicalField this 'f_touchButtonLocationHelper)))))
                    (setf l_rowIndex (JR.i32 (- l_rowIndex 1)))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn l_paintableTable))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this TouchButtonsMappingPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_totalColumns l_totalRows l_rowIndex l_index)
    (cl-block jreturn
        (setf l_totalColumns (jm_getTotalColumns_0 (JR.lexicalField this 'f_touchButtonLocationHelper)))
        (setf l_totalRows (jm_getTotalRows_0 (JR.lexicalField this 'f_touchButtonLocationHelper)))
        (progn
            (setf l_index (JR.i32 (- l_totalColumns 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (progn
                (setf l_rowIndex (JR.i32 (- l_totalRows 1)))
                (cl-block jbreak (while (>= l_rowIndex 0)
                    (cl-block jcontinue
                (jm_paint_1 (aref (aref (JR.lexicalField this 'f_paintableTable) l_index) l_rowIndex) l_graphics))
                    (setf l_rowIndex (JR.i32 (- l_rowIndex 1)))))))
                (setf l_index (JR.i32 (- l_index 1))))))))))
(JR.inheritStatics "TouchButtonsMappingPaintable" "Paintable")


(JR.classPackage "TouchButtonsMappingPaintable" "org.allbinary.input.motion.button")

