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
;;;; package org.allbinary.graphics.form

(defclass ScrollCurrentSelectionForm (ScrollSelectionForm)
  ((f_moveForSmallScreen :initform nil)
   (f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_processor :initform nil)
   (f_preItemIndexDx :initform nil)
   (f_dx :initform 0)
   (f_dy :initform 0)
   (f_maxWidth :initform 0)))

(JR.registerInterfaces (quote ScrollCurrentSelectionForm) (quote (UpdateMyFontInterface )))

    
(defun ScrollCurrentSelectionForm.jnew_8 (l_title l_items l_formPaintableFactory l_border l_adjustedExtraBorder l_moveForSmallScreen l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'ScrollCurrentSelectionForm)))
    (ScrollCurrentSelectionForm.jinit_8 this l_title l_items l_formPaintableFactory l_border l_adjustedExtraBorder l_moveForSmallScreen l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun ScrollCurrentSelectionForm.jinit_8 (this l_title l_items l_formPaintableFactory l_border l_adjustedExtraBorder l_moveForSmallScreen l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ScrollSelectionForm" 7 this l_title l_items l_formPaintableFactory l_border l_adjustedExtraBorder l_backgroundBasicColor l_foregroundBasicColor)
    
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    (setf (slot-value this 'f_processor) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_preItemIndexDx) (ItemIndexDx.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_maxWidth) 0) nil)
        (setf (JR.lexicalField this 'f_moveForSmallScreen) l_moveForSmallScreen)))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this ScrollCurrentSelectionForm) l_rectangle l_formType)
  (if (or (and l_rectangle (with-no-warnings (cl-next-method-p)) (cl-find-class 'Rectangle) (not (JR.instanceOf l_rectangle 'Rectangle))) (and l_formType (with-no-warnings (cl-next-method-p)) (cl-find-class 'FormType) (not (JR.instanceOf l_formType 'FormType)))) (cl-call-next-method)
  (let (l_formTypeFactory)
    (cl-block jreturn
        (JR.superCall (quote ScrollSelectionForm) (function jm_init_2) this l_rectangle l_formType)
        (setf l_formTypeFactory (FormTypeFactory.jm_getInstance_0))
        (if (eq l_formType (slot-value l_formTypeFactory 'f_TEMP_HORIZONTAL_FORM))
            (progn
            (setf (JR.lexicalField this 'f_processor) (TempHorizontalFormProcessor.jnew_1 this))
            (setf (JR.lexicalField this 'f_preItemIndexDx) (TempHorizontalItemIndexDx.jnew_1 this)))
            (if (eq l_formType (slot-value l_formTypeFactory 'f_HORIZONTAL_FORM))
            (progn
            (setf (JR.lexicalField this 'f_processor) (HorizontalFormProcessor.jnew_1 this))
            (setf (JR.lexicalField this 'f_preItemIndexDx) (HorizontalItemIndexDx.jnew_1 this)))
            (if (eq l_formType (slot-value l_formTypeFactory 'f_VERTICAL_CENTER_FORM))
            (progn
            (setf (JR.lexicalField this 'f_processor) (VerticalFormProcessor.jnew_1 this))
            (setf (JR.lexicalField this 'f_preItemIndexDx) (VerticalItemIndexDx.jnew_1 this)))
            (if (eq l_formType (slot-value l_formTypeFactory 'f_NULL_FORM_TYPE))
            (progn
            nil)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_formTypeFactory 'f_UNK) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT)))))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))))))

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this ScrollCurrentSelectionForm) l_graphics)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_processTempHorizontalForm_0) (cl-defgeneric jm_processTempHorizontalForm_0 (this)))
(cl-defmethod jm_processTempHorizontalForm_0 ((this ScrollCurrentSelectionForm))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dx) (JR.i32 (+ (JR.i32 (- (JR.lexicalField this 'f_x) 30)) (ash (jm_getWidth_0 (JR.lexicalField this 'f_rectangle)) (- (logand 1 31))))))
        (setf (JR.lexicalField this 'f_dy) (JR.lexicalField this 'f_y)))))

    
(unless (fboundp 'jm_processHorizontalForm_0) (cl-defgeneric jm_processHorizontalForm_0 (this)))
(cl-defmethod jm_processHorizontalForm_0 ((this ScrollCurrentSelectionForm))
  (let (l_size l_totalWidth l_item l_index l_maxTitleHeight)
    (cl-block jreturn
        (setf l_size (jm_size_0 this))
        (setf l_totalWidth 0)
        (setf l_item nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 this l_index))
            (setf l_totalWidth (JR.i32 (+ l_totalWidth (JR.i32 (+ (jm_getMinimumWidth_0 l_item) (JR.lexicalField this 'f_border)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_dx) (JR.i32 (- (JR.i32 (+ (JR.lexicalField this 'f_x) (ash (jm_getWidth_0 (JR.lexicalField this 'f_rectangle)) (- (logand 1 31))))) (ash l_totalWidth (- (logand 1 31))))))
        (setf (JR.lexicalField this 'f_dy) (JR.i32 (+ (JR.lexicalField this 'f_y) (ash (jm_getHeight_0 (JR.lexicalField this 'f_rectangle)) (- (logand 1 31))))))
        (if (JR.lexicalField this 'f_moveForSmallScreen)
            (progn
            (setf l_maxTitleHeight 175)
            (if (< (JR.lexicalField this 'f_dy) l_maxTitleHeight)
                (progn
                (setf (JR.lexicalField this 'f_dy) l_maxTitleHeight))))))))

    
(unless (fboundp 'jm_processVerticalForm_0) (cl-defgeneric jm_processVerticalForm_0 (this)))
(cl-defmethod jm_processVerticalForm_0 ((this ScrollCurrentSelectionForm))
  (let (l_totalHeight l_size l_item2 l_index l_maxTitleHeight)
    (cl-block jreturn
        (setf l_totalHeight 0)
        (setf l_size (jm_size_0 this))
        (setf l_item2 nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item2 (jm_get_1 this l_index))
            (if (< (JR.lexicalField this 'f_maxWidth) (jm_getMinimumWidth_0 l_item2))
                (progn
                (setf (JR.lexicalField this 'f_maxWidth) (jm_getMinimumWidth_0 l_item2))))
            (setf l_totalHeight (JR.i32 (+ l_totalHeight (JR.i32 (+ (jm_getMinimumHeight_0 l_item2) (JR.lexicalField this 'f_border)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_dx) (JR.idiv (JR.i32 (- (jm_getWidth_0 (JR.lexicalField this 'f_rectangle)) (JR.lexicalField this 'f_maxWidth))) 2))
        (if (> (jm_size_0 this) 0)
            (progn
            (setf (JR.lexicalField this 'f_dy) (JR.i32 (+ (JR.lexicalField this 'f_y) (JR.idiv (JR.i32 (- (jm_getHeight_0 (JR.lexicalField this 'f_rectangle)) l_totalHeight)) 2))))
            (if (JR.lexicalField this 'f_moveForSmallScreen)
                (progn
                (setf l_maxTitleHeight 175)
                (if (< (JR.lexicalField this 'f_dy) l_maxTitleHeight)
                    (progn
                    (setf (JR.lexicalField this 'f_dy) l_maxTitleHeight))))))
            (progn
            (setf (JR.lexicalField this 'f_dy) (JR.lexicalField this 'f_y)))))))

    
(unless (fboundp 'jm_getXTempHorizontalForm_4) (cl-defgeneric jm_getXTempHorizontalForm_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getXTempHorizontalForm_4 ((this ScrollCurrentSelectionForm) l_index l_item l_dx l_dy)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getDiffX_1 this l_item)))))

    
(unless (fboundp 'jm_getXHorizontalForm_4) (cl-defgeneric jm_getXHorizontalForm_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getXHorizontalForm_4 ((this ScrollCurrentSelectionForm) l_index l_item l_dx l_dy)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getXVerticalForm_4) (cl-defgeneric jm_getXVerticalForm_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getXVerticalForm_4 ((this ScrollCurrentSelectionForm) l_index l_item l_dx l_dy)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (jm_getDiffX_1 this l_item) (JR.lexicalField this 'f_halfBorder)))))))

    
(unless (fboundp 'jm_getDiffX_1) (cl-defgeneric jm_getDiffX_1 (this p1)))
(cl-defmethod jm_getDiffX_1 ((this ScrollCurrentSelectionForm) l_item)
  (if (or (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ash (JR.i32 (- (JR.lexicalField this 'f_maxWidth) (jm_getMinimumWidth_0 l_item))) (- (logand 1 31))))))))

    
(unless (fboundp 'jm_getDx_0) (cl-defgeneric jm_getDx_0 (this)))
(cl-defmethod jm_getDx_0 ((this ScrollCurrentSelectionForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dx)))))

    
(unless (fboundp 'jm_getDy_0) (cl-defgeneric jm_getDy_0 (this)))
(cl-defmethod jm_getDy_0 ((this ScrollCurrentSelectionForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dy)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this ScrollCurrentSelectionForm) l_graphics)
  (let (l_delta l_deltaX l_deltaY l_size l_formTypeFactory l_item l_diffX l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_process_0 (JR.lexicalField this 'f_processor))
            (setf l_delta 0)
            (setf l_deltaX (jm_getDx_0 this))
            (setf l_deltaY (jm_getDy_0 this))
            (setf l_size (jm_size_0 this))
            (setf l_formTypeFactory (FormTypeFactory.jm_getInstance_0))
            (setf l_item nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_item (jm_get_1 this l_index))
                (setf l_diffX (jm_getDx_4 (JR.lexicalField this 'f_preItemIndexDx) l_index l_item (JR.lexicalField this 'f_dx) (JR.lexicalField this 'f_dy)))
                (if (= l_index (jm_getSelectedIndex_0 this))
                    (progn
                    (setf l_delta (jm_paintItem_5 this l_graphics l_index l_item (JR.i32 (+ l_deltaX l_diffX)) l_deltaY))
                    (jm_paint_4 (JR.lexicalField this 'f_paintable) l_graphics l_index (JR.i32 (+ l_deltaX l_diffX)) l_deltaY))
                    (progn
                    (setf l_delta (jm_paintUnselectedItem_5 this l_graphics l_index l_item (JR.i32 (+ l_deltaX l_diffX)) l_deltaY))
                    (jm_paint_4 (JR.lexicalField this 'f_paintable) l_graphics l_index (JR.i32 (+ l_deltaX l_diffX)) l_deltaY)))
                (if (eq (JR.lexicalField this 'f_formType) (slot-value l_formTypeFactory 'f_TEMP_HORIZONTAL_FORM))
                    (progn
                    nil)
                    (if (eq (JR.lexicalField this 'f_formType) (slot-value l_formTypeFactory 'f_HORIZONTAL_FORM))
                    (progn
                    (setf l_deltaX l_delta))
                    (if (eq (JR.lexicalField this 'f_formType) (slot-value l_formTypeFactory 'f_VERTICAL_CENTER_FORM))
                    (progn
                    (setf l_deltaY l_delta))
                    (progn
                    (JR.throw (JR.newException "Exception" (slot-value l_formTypeFactory 'f_UNK))))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_PAINT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ScrollCurrentSelectionForm" "ScrollSelectionForm")
(JR.inheritStatics "ScrollCurrentSelectionForm" "UpdateMyFontInterface")


(JR.classPackage "ScrollCurrentSelectionForm" "org.allbinary.graphics.form")

