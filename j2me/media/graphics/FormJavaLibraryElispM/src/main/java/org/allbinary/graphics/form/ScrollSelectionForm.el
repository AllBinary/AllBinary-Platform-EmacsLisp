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

(defclass ScrollSelectionForm (PaintableForm)
  ((f_rectangleCollisionUtil :initform nil)
   (f_border :initform 0)
   (f_halfBorder :initform 0)
   (f_buttonBasicColor :initform nil)
   (f_scrollSelectionFormFormTypeItemIndexPaintable :initform nil)
   (f_formTypeItemIndexDx :initform nil)
   (f_paintable :initform nil)
   (f_adjustedExtraBorder :initform 0)))

(defvar ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_FORM :jnone)
(defun ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_FORM ()
  (when (eq ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_FORM :jnone) (setq ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_FORM nil) (setq ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_FORM (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_FORM)
(defun ScrollSelectionForm.jset_NULL_SCROLL_SELECTION_FORM (value) (setq ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_FORM value))
(gv-define-simple-setter ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_FORM ScrollSelectionForm.jset_NULL_SCROLL_SELECTION_FORM)

(defvar ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM :jnone)
(defun ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM ()
  (when (eq ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM :jnone) (setq ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM nil) (setq ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM)
(defun ScrollSelectionForm.jset_NULL_SCROLL_SELECTION_HORIZONTAL_FORM (value) (setq ScrollSelectionForm.jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM value))
(gv-define-simple-setter ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM ScrollSelectionForm.jset_NULL_SCROLL_SELECTION_HORIZONTAL_FORM)

(defvar ScrollSelectionForm.jcell_INSIDE_FORM :jnone)
(defun ScrollSelectionForm.jstatic_INSIDE_FORM ()
  (when (eq ScrollSelectionForm.jcell_INSIDE_FORM :jnone) (setq ScrollSelectionForm.jcell_INSIDE_FORM nil) (setq ScrollSelectionForm.jcell_INSIDE_FORM " inside form"))
  ScrollSelectionForm.jcell_INSIDE_FORM)
(defun ScrollSelectionForm.jset_INSIDE_FORM (value) (setq ScrollSelectionForm.jcell_INSIDE_FORM value))
(gv-define-simple-setter ScrollSelectionForm.jstatic_INSIDE_FORM ScrollSelectionForm.jset_INSIDE_FORM)

(defvar ScrollSelectionForm.jcell_IS_IN_FORM :jnone)
(defun ScrollSelectionForm.jstatic_IS_IN_FORM ()
  (when (eq ScrollSelectionForm.jcell_IS_IN_FORM :jnone) (setq ScrollSelectionForm.jcell_IS_IN_FORM nil) (setq ScrollSelectionForm.jcell_IS_IN_FORM "isInForm"))
  ScrollSelectionForm.jcell_IS_IN_FORM)
(defun ScrollSelectionForm.jset_IS_IN_FORM (value) (setq ScrollSelectionForm.jcell_IS_IN_FORM value))
(gv-define-simple-setter ScrollSelectionForm.jstatic_IS_IN_FORM ScrollSelectionForm.jset_IS_IN_FORM)

(defvar ScrollSelectionForm.jcell_GET_SELECTED_INDEX :jnone)
(defun ScrollSelectionForm.jstatic_GET_SELECTED_INDEX ()
  (when (eq ScrollSelectionForm.jcell_GET_SELECTED_INDEX :jnone) (setq ScrollSelectionForm.jcell_GET_SELECTED_INDEX nil) (setq ScrollSelectionForm.jcell_GET_SELECTED_INDEX "getSelectedIndexForPoint"))
  ScrollSelectionForm.jcell_GET_SELECTED_INDEX)
(defun ScrollSelectionForm.jset_GET_SELECTED_INDEX (value) (setq ScrollSelectionForm.jcell_GET_SELECTED_INDEX value))
(gv-define-simple-setter ScrollSelectionForm.jstatic_GET_SELECTED_INDEX ScrollSelectionForm.jset_GET_SELECTED_INDEX)

    
(defun ScrollSelectionForm.jm_createForm_6 (l_title l_items l_formPaintableFactory l_border l_backgroundBasicColor l_foregroundBasicColor)
  (let (l_commonStrings l_logUtil)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq l_formPaintableFactory (ItemPaintableFactory.jm_getInstance_0))
                (progn
                (cl-return-from jreturn (ScrollSelectionForm.jnew_7 l_title l_items l_formPaintableFactory l_border (JR.i32 (- 3)) l_backgroundBasicColor l_foregroundBasicColor)))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_logUtil (slot-value l_commonStrings 'f_EXCEPTION))
                (cl-return-from jreturn (PaintableForm.jm_getNullPaintableForm_0))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_e)
            (cl-return-from jreturn (PaintableForm.jm_getNullPaintableForm_0)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun ScrollSelectionForm.jm_getNullScrollSelectionForm_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_FORM) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_FORM) (ScrollSelectionForm.jm_createForm_6 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.newArray nil 0) (ItemPaintableFactory.jm_getInstance_0) 0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))))
        (cl-return-from jreturn (ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_FORM)))))

    
(defun ScrollSelectionForm.jm_getNullScrollSelectionFormHorizontal_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM) (ScrollSelectionForm.jm_createForm_6 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.newArray nil 0) (ItemPaintableFactory.jm_getInstance_0) 0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))))
        (cl-return-from jreturn (ScrollSelectionForm.jstatic_NULL_SCROLL_SELECTION_HORIZONTAL_FORM)))))

    
(defun ScrollSelectionForm.jnew_7 (l_title l_items l_formPaintableFactory l_border l_adjustedExtraBorder l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'ScrollSelectionForm)))
    (ScrollSelectionForm.jinit_7 this l_title l_items l_formPaintableFactory l_border l_adjustedExtraBorder l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun ScrollSelectionForm.jinit_7 (this l_title l_items l_formPaintableFactory l_border l_adjustedExtraBorder l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PaintableForm" 4 this l_title l_items l_backgroundBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    
    
    
    (setf (slot-value this 'f_scrollSelectionFormFormTypeItemIndexPaintable) (ItemIndexPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_formTypeItemIndexDx) (ItemIndexDx.jm_getInstance_0))
    (setf (slot-value this 'f_paintable) (ItemPaintableFactory.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_adjustedExtraBorder) l_adjustedExtraBorder)
        (setf (JR.lexicalField this 'f_buttonBasicColor) l_foregroundBasicColor)
        (setf (JR.lexicalField this 'f_border) l_border)
        (setf (JR.lexicalField this 'f_halfBorder) (ash l_border (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_paintable) (jm_getInstanceItemPaintable_1 l_formPaintableFactory this))))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this ScrollSelectionForm) l_rectangle l_formType)
  (if (or (and l_rectangle (with-no-warnings (cl-next-method-p)) (cl-find-class 'Rectangle) (not (JR.instanceOf l_rectangle 'Rectangle))) (and l_formType (with-no-warnings (cl-next-method-p)) (cl-find-class 'FormType) (not (JR.instanceOf l_formType 'FormType)))) (cl-call-next-method)
  (let (l_formTypeFactory)
    (cl-block jreturn
        (JR.superCall (quote PaintableForm) (function jm_init_2) this l_rectangle l_formType)
        (setf l_formTypeFactory (FormTypeFactory.jm_getInstance_0))
        (if (eq l_formType (slot-value l_formTypeFactory 'f_HORIZONTAL_FORM))
            (progn
            (setf (JR.lexicalField this 'f_scrollSelectionFormFormTypeItemIndexPaintable) (ScrollSelectionFormHorizontalPaintable.jnew_1 this))
            (setf (JR.lexicalField this 'f_formTypeItemIndexDx) (ScrollSelectionFormHorizontalDx.jnew_1 this)))
            (if (eq l_formType (slot-value l_formTypeFactory 'f_VERTICAL_CENTER_FORM))
            (progn
            (setf (JR.lexicalField this 'f_scrollSelectionFormFormTypeItemIndexPaintable) (ScrollSelectionFormVerticalPaintable.jnew_1 this))
            (setf (JR.lexicalField this 'f_formTypeItemIndexDx) (ScrollSelectionFormVericalDx.jnew_1 this)))
            (if (eq l_formType (slot-value l_formTypeFactory 'f_TEMP_HORIZONTAL_FORM))
            (progn
            (setf (JR.lexicalField this 'f_scrollSelectionFormFormTypeItemIndexPaintable) (ScrollSelectionFormTempHorizontalPaintable.jnew_1 this))
            (setf (JR.lexicalField this 'f_formTypeItemIndexDx) (ScrollSelectionFormTempHorizontalDx.jnew_1 this)))
            (if (eq l_formType (slot-value l_formTypeFactory 'f_NULL_FORM_TYPE))
            (progn
            nil)
            (progn
            (JR.throw (JR.newException "Exception" (slot-value l_formTypeFactory 'f_UNK))))))))))))

    
(unless (fboundp 'jm_paintItemHorizontal_5) (cl-defgeneric jm_paintItemHorizontal_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintItemHorizontal_5 ((this ScrollSelectionForm) l_graphics l_index l_item l_x l_y)
  (let (l_width)
    (cl-block jreturn
        (setf l_width (jm_getMinimumWidth_0 l_item))
        (cl-return-from jreturn (JR.i32 (+ (JR.i32 (+ l_x l_width)) (JR.lexicalField this 'f_border)))))))

    
(unless (fboundp 'jm_paintItemVertical_5) (cl-defgeneric jm_paintItemVertical_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintItemVertical_5 ((this ScrollSelectionForm) l_graphics l_index l_item l_x l_y)
  (let (l_height)
    (cl-block jreturn
        (setf l_height (jm_getMinimumHeight_0 l_item))
        (cl-return-from jreturn (JR.i32 (+ (JR.i32 (+ l_y l_height)) (JR.lexicalField this 'f_border)))))))

    
(unless (fboundp 'jm_paintItemTempHorizontal_5) (cl-defgeneric jm_paintItemTempHorizontal_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintItemTempHorizontal_5 ((this ScrollSelectionForm) l_graphics l_index l_item l_x l_y)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getSelectedIndexForPointHorizontalDx_4) (cl-defgeneric jm_getSelectedIndexForPointHorizontalDx_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getSelectedIndexForPointHorizontalDx_4 ((this ScrollSelectionForm) l_index l_item l_dx l_dy)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- l_dx (JR.lexicalField this 'f_halfBorder)))))))

    
(unless (fboundp 'jm_getSelectedIndexForPointVerticalDx_4) (cl-defgeneric jm_getSelectedIndexForPointVerticalDx_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getSelectedIndexForPointVerticalDx_4 ((this ScrollSelectionForm) l_index l_item l_dx l_dy)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ l_dx (jm_getDiffX_1 this l_item)))))))

    
(unless (fboundp 'jm_getSelectedIndexForPointTempHorizontalDx_4) (cl-defgeneric jm_getSelectedIndexForPointTempHorizontalDx_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getSelectedIndexForPointTempHorizontalDx_4 ((this ScrollSelectionForm) l_index l_item l_dx l_dy)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ l_dx (jm_getDiffX_1 this l_item)))))))

    
(unless (fboundp 'jm_append_1) (cl-defgeneric jm_append_1 (this p1)))
(cl-defmethod jm_append_1 ((this ScrollSelectionForm) l_item)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote PaintableForm) (function jm_append_1) this l_item)))))

    
(unless (fboundp 'jm_getSelectedItem_1) (cl-defgeneric jm_getSelectedItem_1 (this p1)))
(cl-defmethod jm_getSelectedItem_1 ((this ScrollSelectionForm) l_point)
  (let (l_index)
    (cl-block jreturn
        (setf l_index (jm_getSelectedIndexForPoint_1 this l_point))
        (if (/= l_index (JR.i32 (- 1)))
            (progn
            (cl-return-from jreturn (jm_get_1 this l_index)))
            (progn
            (cl-return-from jreturn (ABCustomItem.jm_getNullInstance_0)))))))

    
(unless (fboundp 'jm_getItemIndex_1) (cl-defgeneric jm_getItemIndex_1 (this p1)))
(cl-defmethod jm_getItemIndex_1 ((this ScrollSelectionForm) l_item)
  (let (l_nextItem l_size l_index)
    (cl-block jreturn
        (setf l_nextItem nil)
        (setf l_size (jm_size_0 this))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextItem (jm_get_1 this l_index))
            (if (eq l_nextItem l_item)
                (progn
                (cl-return-from jreturn l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getStartIndex_0) (cl-defgeneric jm_getStartIndex_0 (this)))
(cl-defmethod jm_getStartIndex_0 ((this ScrollSelectionForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getSelectedIndexForPoint_1) (cl-defgeneric jm_getSelectedIndexForPoint_1 (this p1)))
(cl-defmethod jm_getSelectedIndexForPoint_1 ((this ScrollSelectionForm) l_point)
  (let (l_start l_size l_dx l_dy l_formTypeFactory l_commonLabels l_stringBuffer l_item l_width l_height l_diffX l_index)
    (cl-block jreturn
        (setf l_start (jm_getStartIndex_0 this))
        (setf l_size (jm_size_0 this))
        (setf l_dx (jm_getDx_0 this))
        (setf l_dy (jm_getDy_0 this))
        (setf l_formTypeFactory (FormTypeFactory.jm_getInstance_0))
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_START_LABEL))
        (jm_appendint_1 l_stringBuffer l_start)
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_TOTAL_LABEL))
        (jm_appendint_1 l_stringBuffer l_size)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (ScrollSelectionForm.jstatic_GET_SELECTED_INDEX))
        (setf l_item nil)
        (setf l_width 0)
        (setf l_height 0)
        (setf l_diffX 0)
        (progn
            (setf l_index l_start)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_item (jm_get_1 this l_index))
            (setf l_width (jm_getMinimumWidth_0 l_item))
            (setf l_height (jm_getMinimumHeight_0 l_item))
            (setf l_diffX (jm_getDx_4 (JR.lexicalField this 'f_formTypeItemIndexDx) l_index l_item l_dx l_dy))
            (if (jm_isInside_6 (JR.lexicalField this 'f_rectangleCollisionUtil) l_diffX (JR.i32 (- l_dy (JR.lexicalField this 'f_halfBorder))) (JR.i32 (+ (JR.i32 (+ l_diffX l_width)) (JR.lexicalField this 'f_border))) (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ l_dy l_height)) (JR.lexicalField this 'f_halfBorder))) 1)) (jm_getX_0 l_point) (jm_getY_0 l_point))
                (progn
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_ITEM_LABEL))
                (jm_append_1 l_stringBuffer (jm_getLabel_0 l_item))
                (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
                (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_INDEX_LABEL))
                (jm_appendint_1 l_stringBuffer l_index)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (ScrollSelectionForm.jstatic_GET_SELECTED_INDEX))
                (cl-return-from jreturn l_index)))
            (if (eq (JR.lexicalField this 'f_formType) (slot-value l_formTypeFactory 'f_HORIZONTAL_FORM))
                (progn
                (setf l_dx (JR.i32 (+ (JR.i32 (+ l_dx l_width)) (JR.lexicalField this 'f_border))))
                (if (> l_dx (jm_getMaxX_0 (JR.lexicalField this 'f_rectangle)))
                    (progn
                    (cl-return-from jbreak))))
                (if (eq (JR.lexicalField this 'f_formType) (slot-value l_formTypeFactory 'f_VERTICAL_CENTER_FORM))
                (progn
                (setf l_dy (JR.i32 (+ (JR.i32 (+ l_dy l_height)) (JR.lexicalField this 'f_border))))
                (if (> l_dy (jm_getMaxY_0 (JR.lexicalField this 'f_rectangle)))
                    (progn
                    (cl-return-from jbreak))))
                (if (eq (JR.lexicalField this 'f_formType) (slot-value l_formTypeFactory 'f_NULL_FORM_TYPE))
                (progn
                nil)
                (progn
                (JR.throw (JR.newException "Exception" (slot-value l_formTypeFactory 'f_UNK))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_processInputKey_1) (cl-defgeneric jm_processInputKey_1 (this p1)))
(cl-defmethod jm_processInputKey_1 ((this ScrollSelectionForm) l_gameKeyCode)
  (let (l_formTypeFactory l_index l_max)
    (cl-block jreturn
        (setf l_formTypeFactory (FormTypeFactory.jm_getInstance_0))
        (if (= (jm_size_0 this) 0)
            (progn
            (cl-return-from jreturn (JR.i32 (- 1)))))
        (setf l_index (jm_getSelectedIndex_0 this))
        (if (or (eq (JR.lexicalField this 'f_formType) (slot-value l_formTypeFactory 'f_HORIZONTAL_FORM)) (eq (JR.lexicalField this 'f_formType) (slot-value l_formTypeFactory 'f_TEMP_HORIZONTAL_FORM)))
            (progn
            (if (= l_gameKeyCode (Canvas.jstatic_RIGHT))
                (progn
                (setf l_index (JR.i32 (+ l_index 1))))
                (if (= l_gameKeyCode (Canvas.jstatic_LEFT))
                (progn
                (setf l_index (JR.i32 (- l_index 1)))))))
            (if (eq (JR.lexicalField this 'f_formType) (slot-value l_formTypeFactory 'f_VERTICAL_CENTER_FORM))
            (progn
            (if (= l_gameKeyCode (Canvas.jstatic_DOWN))
                (progn
                (setf l_index (JR.i32 (+ l_index 1))))
                (if (= l_gameKeyCode (Canvas.jstatic_UP))
                (progn
                (setf l_index (JR.i32 (- l_index 1)))))))
            (if (eq (JR.lexicalField this 'f_formType) (slot-value l_formTypeFactory 'f_NULL_FORM_TYPE))
            (progn
            nil)
            (progn
            (JR.throw (JR.newException "Exception" (slot-value l_formTypeFactory 'f_UNK)))))))
        (setf l_max (JR.i32 (- (jm_size_0 this) 1)))
        (if (< l_index 0)
            (progn
            (jm_setSelectedIndex_1 this 0))
            (if (> l_index l_max)
            (progn
            (jm_setSelectedIndex_1 this l_max))
            (progn
            (jm_setSelectedIndex_1 this l_index))))
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_isInForm_1) (cl-defgeneric jm_isInForm_1 (this p1)))
(cl-defmethod jm_isInForm_1 ((this ScrollSelectionForm) l_point)
  (let ()
    (cl-block jreturn
        (if (jm_isInside_6 (JR.lexicalField this 'f_rectangleCollisionUtil) (JR.lexicalField this 'f_x) (JR.i32 (- (JR.lexicalField this 'f_y) (JR.lexicalField this 'f_halfBorder))) (JR.i32 (+ (jm_getMaxX_0 (JR.lexicalField this 'f_rectangle)) (JR.lexicalField this 'f_border))) (JR.i32 (+ (jm_getMaxY_0 (JR.lexicalField this 'f_rectangle)) (JR.lexicalField this 'f_border))) (jm_getX_0 l_point) (jm_getY_0 l_point))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_toString_1 (StringUtil.jm_getInstance_0) l_point)) (ScrollSelectionForm.jstatic_INSIDE_FORM))) this (ScrollSelectionForm.jstatic_IS_IN_FORM))
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_paintItem_5) (cl-defgeneric jm_paintItem_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintItem_5 ((this ScrollSelectionForm) l_graphics l_index l_item l_x l_y)
  (let (l_width l_height l_adjustedBorder)
    (cl-block jreturn
        (jm_paintXY_3 l_item l_graphics l_x l_y)
        (setf l_width (jm_getMinimumWidth_0 l_item))
        (setf l_height (jm_getMinimumHeight_0 l_item))
        (jm_setColor_1 l_graphics (jm_intValue_0 (jm_getButtonBasicColor_0 this)))
        (setf l_adjustedBorder 3)
        (jm_drawRect_4 l_graphics (JR.i32 (- (JR.i32 (- l_x (JR.lexicalField this 'f_halfBorder))) l_adjustedBorder)) (JR.i32 (- (JR.i32 (- l_y (JR.lexicalField this 'f_halfBorder))) l_adjustedBorder)) (JR.i32 (+ (JR.i32 (+ l_width (JR.lexicalField this 'f_border))) (JR.lexicalField this 'f_adjustedExtraBorder))) (JR.i32 (+ (JR.i32 (+ l_height (JR.lexicalField this 'f_border))) (JR.lexicalField this 'f_adjustedExtraBorder))))
        (cl-return-from jreturn (jm_paint_5 (JR.lexicalField this 'f_scrollSelectionFormFormTypeItemIndexPaintable) l_graphics l_index l_item l_x l_y)))))

    
(unless (fboundp 'jm_paintUnselectedItem_5) (cl-defgeneric jm_paintUnselectedItem_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintUnselectedItem_5 ((this ScrollSelectionForm) l_graphics l_index l_item l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_setColor_1 l_graphics (jm_intValue_0 (jm_getButtonBasicColor_0 this)))
        (jm_paintUnselected_3 l_item l_graphics l_x l_y)
        (cl-return-from jreturn (jm_paint_5 (JR.lexicalField this 'f_scrollSelectionFormFormTypeItemIndexPaintable) l_graphics l_index l_item l_x l_y)))))

    
(unless (fboundp 'jm_getDiffX_1) (cl-defgeneric jm_getDiffX_1 (this p1)))
(cl-defmethod jm_getDiffX_1 ((this ScrollSelectionForm) l_item)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getDx_0) (cl-defgeneric jm_getDx_0 (this)))
(cl-defmethod jm_getDx_0 ((this ScrollSelectionForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_x)))))

    
(unless (fboundp 'jm_getDy_0) (cl-defgeneric jm_getDy_0 (this)))
(cl-defmethod jm_getDy_0 ((this ScrollSelectionForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_y)))))

    
(unless (fboundp 'jm_setButtonBasicColor_1) (cl-defgeneric jm_setButtonBasicColor_1 (this p1)))
(cl-defmethod jm_setButtonBasicColor_1 ((this ScrollSelectionForm) l_buttonBasicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_buttonBasicColor) l_buttonBasicColor))))

    
(unless (fboundp 'jm_getButtonBasicColor_0) (cl-defgeneric jm_getButtonBasicColor_0 (this)))
(cl-defmethod jm_getButtonBasicColor_0 ((this ScrollSelectionForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_buttonBasicColor)))))
(JR.inheritStatics "ScrollSelectionForm" "PaintableForm")


(JR.classPackage "ScrollSelectionForm" "org.allbinary.graphics.form")

