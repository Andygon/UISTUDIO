[](introduction.htm)[](mail.htm)[](menus.htm)
| MDI | TopPreviousNext |
| --- | --- |

| • | cBorder |
| --- | --- |

| • | lCaption |
| --- | --- |

| • | lSysmenu |
| --- | --- |

| • | lmin |
| --- | --- |

| • | lMax |
| --- | --- |

| • | lVScroll |
| --- | --- |

| • | lHScroll |
| --- | --- |

In order to combine several styes use the function nOr():

nOr( nStyle1, nStyle2, ... )

<uKeyDown>An action to perform when pressing a key.

<oParent>The container of the window.

<oBrush>Brush Object attached to the window

<oCursor>Cursor Object attached to the window

<oIcon>Icon Object attached to the window

<oMenu>Menu Object attached to the window

<nClrFore> <nClrBack>The colors to use for the windows. They may be numeric RGB color or xBase string colors.

<uLButtonUp>The action to perform when the mouse left button is released.

<nMenuInfo>The column position where to place the automatic MDI popup menu.

<uDropFiles>The action to perform when a group of files is dropped over the window from an external application.

<nMenuInfo>The popup position in the pulldown menu of the window, where the MDI environment will automatically place information.

<cTitle>The caption of the window.

CLAUSES

MDITo be created as an MDI environment

BORDER <NONE | SINGLE>The style of the border.

NOSYSMENU | NO SYSMENUTo avoid using the typicall system menu.

NOCAPTION | NO CAPTION | NO TITLETo avoid using a caption.

NOICONIZE | NOMINIMIZETo avoid the iconize button.

NOZOOM | NO ZOOM | NOMAXIMIZE | NO MAXIMIZETo avoid the maximize button.

VSCROLL | VERTICAL SCROLLTo automatically show a vertical scrollbar.

ONLBUTTONTo specify the action to perform when a group of files is dropped over the window from an external application.

MENUINFOTo specify the popup position in the pulldown menu of the window, where the MDI environment will automatically place information.

ONDROPFILESTo specify the action to perform when a group of files is dropped over the window from an external application.

HSCROLL | HORIZONTAL SCROLLTo automatically show a horizontal scrollbar.

PIXELTo interpret the coordinates as pixel based instead character based

You must specify the clause MDICHILD to have all the possibilities Windows MDI offers.

MDI programming explanation

What is MDI ?

As soon as you start getting comfortable with Windows you will face one of the more powerful features of it: Multiple Document Interface Windowing.

Most of the Windows commercial applications we use (the Windows Program Manager is written using MDI) take advantage of the possibilities of MDI.

Basically MDI environment is a main Window which has several child Windows inside which can be resized, tiled, cascaded, maximized, created and destroyed very easily. In fact, a MDI environment is like a whole Window environment all by itself.

These features, which may seem very common to you, won't work if you try to get create them using standard Windows. Well, you could do it, but it would mean a lot of code to be written.

Windows, instead, offers the MDI system to create these systems.

Why MDI ?

To make things easier! We automatically get a lot of nice and powerful features without the need to code them. Windows takes control of everything!

The elements of a MDI environment

There is just one big difference to understand about MDI programming:

Windows keeps an 'invisible' Window which extends the entire the client area of the 'frame' Window:

![_bm0](_bm0.gif)

The real 'trick' of the MDI programming is the MDI Client Window which Windows has implemented.

Developing a MDI environment in C language is a very complicated task. In fact, it is one of the most difficult tasks for beginners. But you are lucky because doing it with CA-Clipper and FiveWin it is a very, very easy task!

How to do MDI with FiveWin

To create the main MDI frame Window we use the standard FiveWin Windows creation commands. The only difference is that you must specify the MDI clause. See above.

Now, you start creating the child Windows with the same easy commands. You don't have to worry about the 'ghost' MDI Client Window.

FiveWin automatically manages and talks to the MDI Client Window.

To create a MDI Child Window you again use the standard Window creation commands, but you must specify the clause MDICHILD.

All that you already know about FiveWin is still the same! You only have to remember a few items:

A MDI Frame Window Object has 'DATA' named oWndClient, which is another Windows Object -the 'ghost' MDI Client!-.

In fact, the surface you see inside the MDI frame is the MDI Client!!! Don't forget that. So, if -for example- you plan to place a bitmap on the surface of the MDI frame Window, you really have to place it on the MDI Client. So do this:

@ 2, 2 BITMAP ... OF oWnd:oWndClient

if you forget that, and you just do OF oWnd, you will be placing the bitmap _behind_ the MDI Client, so you will not see the bitmap!!! Remember that! That is the omly 'trick' about MDI programming.

MDI Object Oriented Implementation

If you go deeper in FiveWin architecture, you will discover there are some very powerful Classes supporting all the Windows MDI implementation.

We have developed three main Classes which inherit from base Window Class:

| • | Class TMdiFrame |
| --- | --- |

| • | Class TMdiClient |
| --- | --- |

| • | Class TMdiChild |
| --- | --- |

All of them implement new methods to encapsulate all the power Windows offers to MDI programming.

Remember this:

TMdiFrame is the main Window. It has data named oWndClient which is a TMdiClient Window.

oWndClient has a Clipper array with all the Child Windows you create. The name of that data is aWnd. It is a normal Clipper array. You may use as you wish.

New MDI directions in FiveWin

In previous releases of FiveWin, we planned to develop some new Classes inheriting from TMdiChild to suit some of the 'normal' business applications situations you will face. But now, we have found an easier approach:

Most of the MDI Child Windows you will use will be very similar to each other -once again we stress about business applications development not just 'fancy' programming-. They will have a ButtonBar attached and a main control which automatically resizes to extend the whole visible area of the Child Window.

So, we are giving you a really powerful way of developing MDI environments which is quick and clean:

The way we suggest that you manage MDI child Windows is as follows:

•First, you create the MDI frame. See above syntax.

•Next you start creating -when you need them- the child Windows: Using the above syntax:

DEFINE WINDOW [<oWnd>] ;

[ MDICHILD ] ;

[ FROM <nTop>, <nLeft> TO <nBottom>, <nRight> ] ;

[ TITLE <cTitle> ] ;

[ MENU <oMenu> ] ;

[ ICON <oIco> ] ;

[ OF <oParent> ]

•Now you create a ButtonBar for this Child Window. Use the standard syntax:

DEFINE BUTTONBAR oBar OF <oWndChild>

Attach the buttons in a normal way. Every button will have the actions you define:

DEFINE BUTTON OF oBar ACTION ...

DEFINE BUTTON OF oBar ACTION ...

...

Using this approach easily enhances the functionality of the MDI Child Window without the need to develop a new Class -you are free to do it, but only when really necessary!-

| • | The last step is to create a Control -whatever Class of control you need- and attach it to the Child Window: |
| --- | --- |

@ 0, 0 GET <oControl>... MEMO OF <oWndChild>

@ 0, 0 LISTBOX <oControl> BROWSE ... OF <oWndChild>

etc... -any Class of Control-

And now, we tell the MDI Child to use that control as its main Control:

<oWndChild>:SetControl( <oControl> )

To start using it, you ACTIVATE the Window in the normal way:

ACTIVATE WINDOW <oWndChild> ...

And that is all!

Doing it this way you will be mastering MDI programming in a few minutes without the need to create new Classes or learning very difficult MDI programming rules.

Let CA-Clipper and FiveWin do the hard work for you. This is the power of OOPS and xBase!

See the new version of \IDE\IDE.prg for a real full example on MDI programming.

| • | The last step is to create a Control -whatever Class of control you need- and attach it to the Child Window: | The last step is to create a Control -whatever Class of control you need- and attach it to the Child Window: |
| --- | --- | --- |