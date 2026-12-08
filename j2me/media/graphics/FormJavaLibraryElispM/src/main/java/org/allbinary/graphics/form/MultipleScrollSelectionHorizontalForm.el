;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form

(defclass MultipleScrollSelectionHorizontalForm (ScrollSelectionForm)
  ((f_rectPaintable :initform nil)
   (f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable :initform nil)
   (f_backgroundColor :initform 0)
   (f_myFontProcessor :initform nil)
   (f_logged :initform nil)
   (f_fontHeight :initform 0)))

(JR.registerInterfaces (quote MultipleScrollSelectionHorizontalForm) (quote (UpdateMyFontInterface )))

    
(defun MultipleScrollSelectionHorizontalForm.jm_createForm_7 (l_title l_items l_rectangle l_formType l_border l_backgroundBasicColor l_foregroundBasicColor)
  (let (l_scrollSelectionForm)
    (cl-block jreturn
        (setf l_scrollSelectionForm (MultipleScrollSelectionHorizontalForm.jnew_6 l_title l_items (ItemPaintableFactory.jm_getInstance_0) l_border l_backgroundBasicColor l_foregroundBasicColor))
        (jm_init_2 l_scrollSelectionForm l_rectangle l_formType)
        (cl-return-from jreturn l_scrollSelectionForm))))

    
(defun MultipleScrollSelectionHorizontalForm.jnew_6 (l_title l_items l_formPaintableFactory l_border l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'MultipleScrollSelectionHorizontalForm)))
    (MultipleScrollSelectionHorizontalForm.jinit_6 this l_title l_items l_formPaintableFactory l_border l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun MultipleScrollSelectionHorizontalForm.jinit_6 (this l_title l_items l_formPaintableFactory l_border l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ScrollSelectionForm" 7 this l_title l_items l_formPaintableFactory l_border 3 l_backgroundBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_rectPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable) (ItemIndexPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_backgroundColor) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_TRANSPARENT_GREY)))
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_logged) nil)
    (setf (slot-value this 'f_fontHeight) 0) nil)
        (if (or (J2MEUtil.jm_isJ2ME_0) (J2MEUtil.jm_isHTML_0))
            (progn
            nil)
            (progn
            (setf (JR.lexicalField this 'f_rectPaintable) (MultipleScrollSelectionFormRectPaintable.jnew_1 this))))))
  this)

    
(unless (fboundp 'jm_fillRect_1) (cl-defgeneric jm_fillRect_1 (this p1)))
(cl-defmethod jm_fillRect_1 ((this MultipleScrollSelectionHorizontalForm) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_backgroundColor))
        (jm_fillRect_4 l_graphics (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_y) (jm_getWidth_0 (JR.lexicalField this 'f_rectangle)) (jm_getHeight_0 (JR.lexicalField this 'f_rectangle))))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this MultipleScrollSelectionHorizontalForm) l_rectangle l_formType)
  (if (or (and l_rectangle (with-no-warnings (cl-next-method-p)) (cl-find-class 'Rectangle) (not (JR.instanceOf l_rectangle 'Rectangle))) (and l_formType (with-no-warnings (cl-next-method-p)) (cl-find-class 'FormType) (not (JR.instanceOf l_formType 'FormType)))) (cl-call-next-method)
  (let (l_formTypeFactory)
    (cl-block jreturn
        (JR.superCall (quote ScrollSelectionForm) (function jm_init_2) this l_rectangle l_formType)
        (setf l_formTypeFactory (FormTypeFactory.jm_getInstance_0))
        (if (eq l_formType (slot-value l_formTypeFactory 'f_HORIZONTAL_FORM))
            (progn
            (setf (JR.lexicalField this 'f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable) (MultipleScrollSelectionFormHorizontalPaintable.jnew_1 this)))
            (if (eq l_formType (slot-value l_formTypeFactory 'f_VERTICAL_CENTER_FORM))
            (progn
            (setf (JR.lexicalField this 'f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable) (MultipleScrollSelectionFormVerticalPaintable.jnew_1 this)))
            (if (eq l_formType (slot-value l_formTypeFactory 'f_NULL_FORM_TYPE))
            (progn
            nil)
            (progn
            (JR.throw (JR.newException "Exception" (slot-value l_formTypeFactory 'f_UNK)))))))))))

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this MultipleScrollSelectionHorizontalForm) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_fontHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paintHorizontal_5) (cl-defgeneric jm_paintHorizontal_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintHorizontal_5 ((this MultipleScrollSelectionHorizontalForm) l_graphics l_index l_item l_dx l_dy)
  (let (l_dx2)
    (cl-block jreturn
        (setf l_dx2 (JR.i32 (+ (jm_paintItem_5 this l_graphics l_index l_item l_dx l_dy) (JR.lexicalField this 'f_border))))
        (jm_paint_4 (JR.lexicalField this 'f_paintable) l_graphics l_index l_dx l_dy)
        (setf l_dx l_dx2)
        (cl-return-from jreturn l_dx))))

    
(unless (fboundp 'jm_paintVertical_5) (cl-defgeneric jm_paintVertical_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintVertical_5 ((this MultipleScrollSelectionHorizontalForm) l_graphics l_index l_item l_dx l_dy)
  (let ()
    (cl-block jreturn
        (jm_paintItem_5 this l_graphics l_index l_item l_dx l_dy)
        (jm_paint_4 (JR.lexicalField this 'f_paintable) l_graphics l_index l_dx l_dy)
        (cl-return-from jreturn l_dx))))

    
(unless (fboundp 'jm_getStartIndex_0) (cl-defgeneric jm_getStartIndex_0 (this)))
(cl-defmethod jm_getStartIndex_0 ((this MultipleScrollSelectionHorizontalForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSelectedIndex_0 this)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this MultipleScrollSelectionHorizontalForm) l_graphics)
  (let (l_start l_size l_dx l_dy l_item l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
            (setf l_start (jm_getStartIndex_0 this))
            (setf l_size (jm_size_0 this))
            (setf l_dx (JR.lexicalField this 'f_x))
            (setf l_dy (JR.lexicalField this 'f_y))
            (jm_paint_1 (JR.lexicalField this 'f_rectPaintable) l_graphics)
            (jm_drawString_4 l_graphics (jm_getTitle_0 this) (JR.lexicalField this 'f_x) (JR.i32 (- (JR.lexicalField this 'f_y) (JR.lexicalField this 'f_fontHeight))) 0)
            (setf l_item nil)
            (progn
                (setf l_index l_start)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_item (jm_get_1 this l_index))
                (if (>= l_dx (jm_getMaxX_0 (JR.lexicalField this 'f_rectangle)))
                    (progn
                    (if (JR.lexicalField this 'f_logged)
                        (progn
                        nil)
                        (progn
                        (setf (JR.lexicalField this 'f_logged) t)
                        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "painting beyond maxx: ") (jm_getMaxX_0 (JR.lexicalField this 'f_rectangle)))) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_PAINT))))))
                (setf l_dx (jm_paint_5 (JR.lexicalField this 'f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable) l_graphics l_index l_item l_dx l_dy)))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_put_3 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_PAINT)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "MultipleScrollSelectionHorizontalForm" "ScrollSelectionForm")
(JR.inheritStatics "MultipleScrollSelectionHorizontalForm" "UpdateMyFontInterface")


(JR.classPackage "MultipleScrollSelectionHorizontalForm" "org.allbinary.graphics.form")

